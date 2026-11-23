import 'package:flutter/material.dart';
import '../../api/administration_api.dart';
import '../../api/harbour_api.dart';
import '../../gen/harbour/types/v1/user.pb.dart' as types;
import '../../gen/harbour/user/v1/get_user.pb.dart' as users;

String taskAssigneeName(types.User user) =>
    user.displayName.isEmpty ? user.username : user.displayName;

/// Shared tenant directory picker for task assignees and notification recipients.
Future<types.User?> showEmployeePicker(
  BuildContext context, {
  required AdministrationGateway? gateway,
}) => showDialog<types.User>(
  context: context,
  builder: (_) => _EmployeePicker(gateway: gateway),
);

/// Uses the tenant's user directory; role names are shown rather than assuming
/// a particular tenant's custom role ID means staff.
class TaskAssigneeField extends FormField<types.User> {
  TaskAssigneeField({
    super.key,
    required AdministrationGateway? gateway,
    required ValueChanged<types.User> onChanged,
  }) : super(
         validator: (value) => value == null ? 'Select an employee.' : null,
         builder: (state) => InputDecorator(
           decoration: InputDecoration(
             labelText: 'Assigned employee',
             errorText: state.errorText,
           ),
           child: Row(
             children: [
               Expanded(
                 child: Text(
                   state.value == null
                       ? 'Select from your organization'
                       : '${taskAssigneeName(state.value!)} (@${state.value!.username})',
                 ),
               ),
               TextButton(
                 onPressed: () async {
                   final user = await showDialog<types.User>(
                     context: state.context,
                     builder: (_) => _EmployeePicker(gateway: gateway),
                   );
                   if (user != null && state.mounted) {
                     state.didChange(user);
                     onChanged(user);
                   }
                 },
                 child: Text(
                   state.value == null ? 'Choose employee' : 'Change employee',
                 ),
               ),
             ],
           ),
         ),
       );
}

class _EmployeePicker extends StatefulWidget {
  const _EmployeePicker({required this.gateway});
  final AdministrationGateway? gateway;
  @override
  State<_EmployeePicker> createState() => _EmployeePickerState();
}

class _EmployeePickerState extends State<_EmployeePicker> {
  final _search = TextEditingController();
  List<users.UserSummary> _users = [];
  bool _loading = false, _hasNext = false;
  int _page = 1, _generation = 0;
  String? _error;
  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _load({int page = 1}) async {
    final gateway = widget.gateway;
    if (gateway == null) {
      setState(() => _error = 'Sign in to load employees from the server.');
      return;
    }
    final generation = ++_generation;
    setState(() {
      _loading = true;
      _error = null;
      _users = [];
    });
    try {
      final response = await gateway.listUsers(
        query: _search.text.trim(),
        page: page,
      );
      if (!mounted || generation != _generation) return;
      setState(() {
        _users = response.results
            .where((row) => !row.user.hasDeletedAt())
            .toList();
        _page = response.pagination.currentPage > 0
            ? response.pagination.currentPage
            : page;
        _hasNext =
            response.results.length == 20 &&
            _page < response.pagination.totalPage;
      });
    } catch (error) {
      if (mounted && generation == _generation) {
        setState(() => _error = HarbourApiException.from(error).message);
      }
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Choose employee'),
    content: SizedBox(
      width: 560,
      height: 420,
      child: Column(
        children: [
          TextField(
            controller: _search,
            onSubmitted: (_) => _load(),
            decoration: InputDecoration(
              labelText: 'Search name or email',
              suffixIcon: IconButton(
                tooltip: 'Search employees',
                onPressed: _loading ? null : () => _load(),
                icon: const Icon(Icons.search),
              ),
            ),
          ),
          if (_loading) const LinearProgressIndicator(),
          if (_error != null) ...[
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            if (widget.gateway != null)
              TextButton(onPressed: () => _load(), child: const Text('Retry')),
          ],
          Expanded(
            child: !_loading && _error == null && _users.isEmpty
                ? const Center(child: Text('No matching employees.'))
                : ListView(
                    children: [
                      for (final row in _users)
                        ListTile(
                          key: ValueKey('employee-${row.user.id}'),
                          title: Text(
                            '${taskAssigneeName(row.user)} (@${row.user.username})',
                          ),
                          subtitle: Text(
                            [
                              row.user.email,
                              row.roles.map((r) => r.name).join(', '),
                            ].where((s) => s.isNotEmpty).join('\n'),
                          ),
                          onTap: () => Navigator.pop(context, row.user),
                        ),
                    ],
                  ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                tooltip: 'Previous employees',
                onPressed: !_loading && _page > 1
                    ? () => _load(page: _page - 1)
                    : null,
                icon: const Icon(Icons.chevron_left),
              ),
              Text('Page $_page'),
              IconButton(
                tooltip: 'Next employees',
                onPressed: !_loading && _hasNext
                    ? () => _load(page: _page + 1)
                    : null,
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
    ],
  );
}
