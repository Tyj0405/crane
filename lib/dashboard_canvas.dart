import 'package:flutter/material.dart';

class DashboardTile {
  const DashboardTile({
    required this.id,
    required this.title,
    required this.build,
    this.wide = false,
  });
  final String id;
  final String title;
  final bool wide;
  final Widget Function(double width) build;
}

/// Edits a draft; only Save passes the complete ordered layout to the owner.
class DashboardCanvas extends StatefulWidget {
  const DashboardCanvas({
    super.key,
    required this.tiles,
    required this.layout,
    required this.onSave,
    required this.headerBuilder,
    required this.status,
  });
  final List<DashboardTile> tiles;
  final List<String>? layout;
  final ValueChanged<List<String>> onSave;
  final Widget Function(Widget controls) headerBuilder;
  final Widget status;

  @override
  State<DashboardCanvas> createState() => _DashboardCanvasState();
}

class _DashboardCanvasState extends State<DashboardCanvas> {
  List<String>? _draft;
  bool get _editing => _draft != null;
  List<String> get _saved =>
      widget.layout ?? widget.tiles.map((tile) => tile.id).toList();
  List<String> get _visible => (_draft ?? _saved)
      .where((id) => widget.tiles.any((tile) => tile.id == id))
      .toSet()
      .toList();

  void _move(String source, String target) {
    if (!_editing || source == target) return;
    final sourceIndex = _draft!.indexOf(source);
    final targetIndex = _draft!.indexOf(target);
    if (sourceIndex < 0 || targetIndex < 0) return;
    setState(() {
      _draft!.removeAt(sourceIndex);
      _draft!.insert(targetIndex, source);
    });
  }

  Future<void> _add() async {
    final hidden = widget.tiles
        .where((tile) => !_visible.contains(tile.id))
        .toList();
    final selected = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add dashboard block'),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: hidden
                  .map(
                    (tile) => ListTile(
                      title: Text(tile.title),
                      trailing: const Icon(Icons.add),
                      onTap: () => Navigator.pop(context, tile.id),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
    if (!mounted || !_editing || selected == null) return;
    setState(() {
      if (!_draft!.contains(selected)) _draft!.add(selected);
    });
  }

  @override
  Widget build(BuildContext context) {
    final ids = _visible;
    final controls = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        if (!_editing)
          OutlinedButton.icon(
            onPressed: () => setState(() => _draft = [...ids]),
            icon: const Icon(Icons.dashboard_customize_outlined),
            label: const Text('Customize'),
          ),
        if (_editing) ...[
          OutlinedButton.icon(
            onPressed: ids.length < widget.tiles.length ? _add : null,
            icon: const Icon(Icons.add),
            label: const Text('Add block'),
          ),
          OutlinedButton.icon(
            onPressed: () => setState(
              () => _draft = widget.tiles.map((tile) => tile.id).toList(),
            ),
            icon: const Icon(Icons.restore),
            label: const Text('Reset layout'),
          ),
          OutlinedButton(
            onPressed: () => setState(() => _draft = null),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            onPressed: () {
              widget.onSave(List<String>.unmodifiable(ids));
              setState(() => _draft = null);
            },
            icon: const Icon(Icons.save_outlined),
            label: const Text('Save layout'),
          ),
        ],
      ],
    );
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        widget.headerBuilder(controls),
        const SizedBox(height: 12),
        if (_editing)
          const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: Text(
              'Drag the handle to reorder blocks. × hides a block; Add block brings it back. Changes are kept for this sign-in after saving.',
            ),
          ),
        widget.status,
        const SizedBox(height: 18),
        if (ids.isEmpty)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'No dashboard blocks selected. Use Customize → Add block to show information.',
            ),
          ),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 1120
                ? 4
                : constraints.maxWidth >= 650
                ? 2
                : 1;
            final smallWidth =
                (constraints.maxWidth - (columns - 1) * 14) / columns;
            final wideWidth = constraints.maxWidth >= 900
                ? (constraints.maxWidth - 14) / 2
                : constraints.maxWidth;
            return Wrap(
              spacing: 14,
              runSpacing: 14,
              children: ids.map((id) {
                final tile = widget.tiles.firstWhere((tile) => tile.id == id);
                final width = tile.wide ? wideWidth : smallWidth;
                final content = tile.build(width);
                if (!_editing) {
                  return SizedBox(
                    key: ValueKey('block-$id'),
                    width: width,
                    child: content,
                  );
                }
                return DragTarget<String>(
                  key: ValueKey('target-$id'),
                  onWillAcceptWithDetails: (details) =>
                      details.data != id && ids.contains(details.data),
                  onAcceptWithDetails: (details) => _move(details.data, id),
                  builder: (context, candidates, rejected) => Container(
                    width: width,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: candidates.isNotEmpty
                            ? Colors.teal
                            : const Color(0xFFB2CDCF),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(14),
                      color: candidates.isNotEmpty
                          ? const Color(0xFFD7EFEE)
                          : null,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              key: ValueKey('remove-$id'),
                              tooltip: 'Hide ${tile.title}',
                              onPressed: () =>
                                  setState(() => _draft!.remove(id)),
                              icon: const Icon(Icons.close, size: 18),
                            ),
                            const Spacer(),
                            PopupMenuButton<int>(
                              tooltip: 'Move ${tile.title}',
                              icon: const Icon(Icons.swap_vert, size: 18),
                              onSelected: (offset) =>
                                  _move(id, ids[ids.indexOf(id) + offset]),
                              itemBuilder: (context) => [
                                if (ids.indexOf(id) > 0)
                                  const PopupMenuItem(
                                    value: -1,
                                    child: Text('Move earlier'),
                                  ),
                                if (ids.indexOf(id) < ids.length - 1)
                                  const PopupMenuItem(
                                    value: 1,
                                    child: Text('Move later'),
                                  ),
                              ],
                            ),
                            Draggable<String>(
                              data: id,
                              key: ValueKey('drag-$id'),
                              feedback: Material(
                                elevation: 8,
                                borderRadius: BorderRadius.circular(12),
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Text(tile.title),
                                ),
                              ),
                              childWhenDragging: const Padding(
                                padding: EdgeInsets.all(12),
                                child: Icon(
                                  Icons.drag_indicator,
                                  color: Colors.grey,
                                ),
                              ),
                              child: MouseRegion(
                                cursor: SystemMouseCursors.grab,
                                child: Tooltip(
                                  message: 'Drag ${tile.title}',
                                  child: const Padding(
                                    padding: EdgeInsets.all(12),
                                    child: Icon(Icons.drag_indicator),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        // Block navigation while editing, without changing live data.
                        IgnorePointer(child: content),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}
