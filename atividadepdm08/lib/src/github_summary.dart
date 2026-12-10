import 'package:flutter/material.dart';
import 'package:github/github.dart';
import 'package:url_launcher/url_launcher_string.dart';

class GitHubSummary extends StatefulWidget {
  const GitHubSummary({required this.gitHub, super.key});

  final GitHub gitHub;

  @override
  State<GitHubSummary> createState() => _GitHubSummaryState();
}

class _GitHubSummaryState extends State<GitHubSummary> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        NavigationRail(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          labelType: NavigationRailLabelType.selected,
          destinations: const [
            NavigationRailDestination(
              icon: Icon(Icons.folder_outlined),
              selectedIcon: Icon(Icons.folder),
              label: Text('Repositórios'),
            ),
            NavigationRailDestination(
              icon: Icon(Icons.bug_report_outlined),
              selectedIcon: Icon(Icons.bug_report),
              label: Text('Issues'),
            ),
            NavigationRailDestination(
              icon: Icon(Icons.merge_type_outlined),
              selectedIcon: Icon(Icons.merge_type),
              label: Text('Pull Requests'),
            ),
          ],
        ),
        const VerticalDivider(thickness: 1, width: 1),
        Expanded(
          child: IndexedStack(
            index: _selectedIndex,
            children: [
              RepositoriesList(gitHub: widget.gitHub),
              AssignedIssuesList(gitHub: widget.gitHub),
              PullRequestsList(gitHub: widget.gitHub),
            ],
          ),
        ),
      ],
    );
  }
}

/// Widget genérico que carrega uma lista e mostra loading / erro / dados.
class _FutureList<T> extends StatelessWidget {
  const _FutureList({
    required this.future,
    required this.itemBuilder,
    required this.emptyText,
  });

  final Future<List<T>> future;
  final Widget Function(BuildContext, T) itemBuilder;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<T>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('${snapshot.error}'));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final items = snapshot.data!;
        if (items.isEmpty) return Center(child: Text(emptyText));
        return ListView.builder(
          primary: false,
          itemCount: items.length,
          itemBuilder: (context, index) => itemBuilder(context, items[index]),
        );
      },
    );
  }
}

class RepositoriesList extends StatefulWidget {
  const RepositoriesList({required this.gitHub, super.key});
  final GitHub gitHub;

  @override
  State<RepositoriesList> createState() => _RepositoriesListState();
}

class _RepositoriesListState extends State<RepositoriesList> {
  late final Future<List<Repository>> _repositories =
      widget.gitHub.repositories.listRepositories().toList();

  @override
  Widget build(BuildContext context) {
    return _FutureList<Repository>(
      future: _repositories,
      emptyText: 'Nenhum repositório.',
      itemBuilder: (context, repository) => ListTile(
        title: Text('${repository.owner?.login ?? ''}/${repository.name}'),
        subtitle: Text(repository.description),
        onTap: () => _launchUrl(context, repository.htmlUrl),
      ),
    );
  }
}

class AssignedIssuesList extends StatefulWidget {
  const AssignedIssuesList({required this.gitHub, super.key});
  final GitHub gitHub;

  @override
  State<AssignedIssuesList> createState() => _AssignedIssuesListState();
}

class _AssignedIssuesListState extends State<AssignedIssuesList> {
  late final Future<List<Issue>> _assignedIssues =
      widget.gitHub.issues.listByUser().toList();

  @override
  Widget build(BuildContext context) {
    return _FutureList<Issue>(
      future: _assignedIssues,
      emptyText: 'Nenhuma issue atribuída a você.',
      itemBuilder: (context, issue) => ListTile(
        title: Text(issue.title),
        subtitle: Text('${_nameWithOwner(issue)} '
            'Issue #${issue.number} '
            'aberta por ${issue.user?.login ?? ''}'),
        onTap: () => _launchUrl(context, issue.htmlUrl),
      ),
    );
  }

  String _nameWithOwner(Issue issue) {
    final endIndex = issue.url.lastIndexOf('/issues/');
    return issue.url.substring(29, endIndex);
  }
}

class PullRequestsList extends StatefulWidget {
  const PullRequestsList({required this.gitHub, super.key});
  final GitHub gitHub;

  @override
  State<PullRequestsList> createState() => _PullRequestsListState();
}

class _PullRequestsListState extends State<PullRequestsList> {
  late final Future<List<PullRequest>> _pullRequests = widget.gitHub.pullRequests
      .list(RepositorySlug('flutter', 'flutter'), pages: 1)
      .toList();

  @override
  Widget build(BuildContext context) {
    return _FutureList<PullRequest>(
      future: _pullRequests,
      emptyText: 'Nenhum pull request.',
      itemBuilder: (context, pr) => ListTile(
        title: Text(pr.title ?? ''),
        subtitle: Text('flutter/flutter '
            'PR #${pr.number} '
            'aberto por ${pr.user?.login ?? ''} '
            '(${pr.state?.toLowerCase() ?? ''})'),
        onTap: () => _launchUrl(context, pr.htmlUrl ?? ''),
      ),
    );
  }
}

Future<void> _launchUrl(BuildContext context, String url) async {
  if (await canLaunchUrlString(url)) {
    await launchUrlString(url);
  } else if (context.mounted) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Erro de navegação'),
        content: Text('Não foi possível abrir $url'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }
}
