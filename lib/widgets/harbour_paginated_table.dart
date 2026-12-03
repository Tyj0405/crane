import 'dart:math' as math;

import 'package:flutter/material.dart';

class HarbourPaginatedTable extends StatefulWidget {
  const HarbourPaginatedTable({
    super.key,
    required this.table,
    this.initialPageSize = 5,
    this.pageSizeOptions = const [5, 10, 20, 50],
    this.currentPage,
    this.totalPages,
    this.onPageChanged,
  }) : assert((currentPage == null) == (onPageChanged == null)),
       assert((totalPages == null) == (onPageChanged == null));

  final DataTable table;
  // When supplied, rows are already paginated by the server. Page numbers are 1-based.
  final int? currentPage;
  final int? totalPages;
  final ValueChanged<int>? onPageChanged;
  final int initialPageSize;
  final List<int> pageSizeOptions;

  @override
  State<HarbourPaginatedTable> createState() => _HarbourPaginatedTableState();
}

class _HarbourPaginatedTableState extends State<HarbourPaginatedTable> {
  final ScrollController _horizontalController = ScrollController();
  late int _pageSize = widget.initialPageSize;
  int _pageIndex = 0;

  @override
  void didUpdateWidget(covariant HarbourPaginatedTable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.table.rows.length != widget.table.rows.length) {
      _pageIndex = 0;
    }
  }

  @override
  void dispose() {
    _horizontalController.dispose();
    super.dispose();
  }

  void _changePage(int pageIndex) {
    if (widget.onPageChanged case final onPageChanged?) {
      onPageChanged(pageIndex + 1);
    } else {
      setState(() => _pageIndex = pageIndex);
    }
    if (_horizontalController.hasClients) {
      _horizontalController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final source = widget.table;
    final rowCount = source.rows.length;
    final serverPaged = widget.onPageChanged != null;
    final pageCount = math.max(
      1,
      widget.totalPages ?? (rowCount + _pageSize - 1) ~/ _pageSize,
    );
    final requestedIndex = widget.currentPage == null
        ? _pageIndex
        : widget.currentPage! - 1;
    final pageIndex = requestedIndex.clamp(0, pageCount - 1);
    final firstRow = serverPaged ? 0 : pageIndex * _pageSize;
    final lastRow = math.min(firstRow + _pageSize, rowCount);
    final rows = serverPaged
        ? source.rows
        : source.rows.sublist(firstRow, lastRow);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) => Scrollbar(
            controller: _horizontalController,
            thumbVisibility: true,
            trackVisibility: true,
            interactive: true,
            thickness: 8,
            radius: const Radius.circular(8),
            scrollbarOrientation: ScrollbarOrientation.bottom,
            child: SingleChildScrollView(
              controller: _horizontalController,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(bottom: 14),
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: constraints.maxWidth),
                child: _tableWithRows(source, rows),
              ),
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: const BoxDecoration(
            color: Color(0xFFF7F9FB),
            border: Border(top: BorderSide(color: Color(0xFFDCE4E8))),
          ),
          child: Align(
            alignment: Alignment.centerRight,
            child: Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (!serverPaged)
                  Text(
                    rowCount == 0
                        ? '0 records'
                        : '${firstRow + 1}–$lastRow of $rowCount records',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF62717E),
                    ),
                  ),
                const Text(
                  'Rows per page',
                  style: TextStyle(fontSize: 12, color: Color(0xFF62717E)),
                ),
                DropdownButtonHideUnderline(
                  child: DropdownButton<int>(
                    value: _pageSize,
                    isDense: true,
                    items: widget.pageSizeOptions
                        .map(
                          (size) => DropdownMenuItem(
                            value: size,
                            child: Text('$size'),
                          ),
                        )
                        .toList(),
                    onChanged: serverPaged
                        ? null
                        : (value) {
                            if (value == null) return;
                            setState(() {
                              _pageSize = value;
                              _pageIndex = 0;
                            });
                          },
                  ),
                ),
                IconButton(
                  constraints: const BoxConstraints(
                    minWidth: 44,
                    minHeight: 44,
                  ),
                  tooltip: 'Previous page',
                  onPressed: pageIndex == 0
                      ? null
                      : () => _changePage(pageIndex - 1),
                  icon: const Icon(Icons.chevron_left_rounded),
                ),
                const Text('Page', style: TextStyle(fontSize: 12)),
                DropdownButtonHideUnderline(
                  child: DropdownButton<int>(
                    value: pageIndex + 1,
                    isDense: true,
                    items: List.generate(
                      pageCount,
                      (index) => DropdownMenuItem(
                        value: index + 1,
                        child: Text('${index + 1}'),
                      ),
                    ),
                    onChanged: (value) {
                      if (value != null) _changePage(value - 1);
                    },
                  ),
                ),
                Text('of $pageCount', style: const TextStyle(fontSize: 12)),
                IconButton(
                  constraints: const BoxConstraints(
                    minWidth: 44,
                    minHeight: 44,
                  ),
                  tooltip: 'Next page',
                  onPressed: pageIndex >= pageCount - 1
                      ? null
                      : () => _changePage(pageIndex + 1),
                  icon: const Icon(Icons.chevron_right_rounded),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  DataTable _tableWithRows(DataTable source, List<DataRow> rows) {
    // Keep action alignment consistent for all tables using this shared widget.
    final actionColumns = <int>{
      for (var i = 0; i < source.columns.length; i++)
        if (source.columns[i].label is Text &&
            {'ACTION', 'ACTIONS'}.contains(
              (source.columns[i].label as Text).data?.trim().toUpperCase(),
            ))
          i,
    };
    return DataTable(
      columns: [
        for (var i = 0; i < source.columns.length; i++)
          if (!actionColumns.contains(i))
            source.columns[i]
          else
            DataColumn(
              label: source.columns[i].label,
              columnWidth: source.columns[i].columnWidth,
              tooltip: source.columns[i].tooltip,
              numeric: true,
              onSort: source.columns[i].onSort,
              mouseCursor: source.columns[i].mouseCursor,
              headingRowAlignment: MainAxisAlignment.end,
            ),
      ],
      rows: [
        for (final row in rows)
          DataRow(
            key: row.key,
            selected: row.selected,
            onSelectChanged: row.onSelectChanged,
            onLongPress: row.onLongPress,
            onHover: row.onHover,
            color: row.color,
            mouseCursor: row.mouseCursor,
            cells: [
              for (var i = 0; i < row.cells.length; i++)
                if (!actionColumns.contains(i))
                  row.cells[i]
                else
                  DataCell(
                    Align(
                      alignment: Alignment.centerRight,
                      child: _rightAlignedActions(row.cells[i].child),
                    ),
                    placeholder: row.cells[i].placeholder,
                    showEditIcon: row.cells[i].showEditIcon,
                    onTap: row.cells[i].onTap,
                    onLongPress: row.cells[i].onLongPress,
                    onTapDown: row.cells[i].onTapDown,
                    onDoubleTap: row.cells[i].onDoubleTap,
                    onTapCancel: row.cells[i].onTapCancel,
                  ),
            ],
          ),
      ],
      sortColumnIndex: source.sortColumnIndex,
      sortAscending: source.sortAscending,
      onSelectAll: source.onSelectAll,
      decoration: source.decoration,
      dataRowColor: source.dataRowColor,
      dataRowMinHeight: source.dataRowMinHeight,
      dataRowMaxHeight: source.dataRowMaxHeight,
      dataTextStyle: source.dataTextStyle,
      headingRowColor: source.headingRowColor,
      headingRowHeight: source.headingRowHeight,
      headingTextStyle: source.headingTextStyle,
      horizontalMargin: source.horizontalMargin,
      columnSpacing: source.columnSpacing,
      showCheckboxColumn: source.showCheckboxColumn,
      showBottomBorder: source.showBottomBorder,
      dividerThickness: source.dividerThickness,
      checkboxHorizontalMargin: source.checkboxHorizontalMargin,
      border: source.border,
      clipBehavior: source.clipBehavior,
    );
  }

  Widget _rightAlignedActions(Widget child) {
    if (child is Row) {
      return Row(
        key: child.key,
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: child.mainAxisSize,
        crossAxisAlignment: child.crossAxisAlignment,
        textDirection: child.textDirection,
        verticalDirection: child.verticalDirection,
        textBaseline: child.textBaseline,
        spacing: child.spacing,
        children: child.children,
      );
    }
    if (child is Wrap) {
      return Wrap(
        key: child.key,
        direction: child.direction,
        alignment: WrapAlignment.end,
        spacing: child.spacing,
        runAlignment: child.runAlignment,
        runSpacing: child.runSpacing,
        crossAxisAlignment: child.crossAxisAlignment,
        textDirection: child.textDirection,
        verticalDirection: child.verticalDirection,
        clipBehavior: child.clipBehavior,
        children: child.children,
      );
    }
    return child;
  }
}
