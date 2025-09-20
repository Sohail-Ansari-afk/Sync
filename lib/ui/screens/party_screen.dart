import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';
import '../../models/party.dart';
import '../../services/party_service.dart';
import 'party_lobby_screen.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class PartyScreen extends StatefulWidget {
  const PartyScreen({super.key});

  @override
  State<PartyScreen> createState() => _PartyScreenState();
}

class _PartyScreenState extends State<PartyScreen> {
  final TextEditingController _codeController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Party'),
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: _showQRScanner,
          ),
        ],
      ),
      body: StreamBuilder<Party>(
        stream: PartyService.partyStream,
        builder: (context, snapshot) {
          final theme = Theme.of(context);
          
          // When there is no active party yet, show join/create UI
          if (!snapshot.hasData) {
            return _buildEmptyState(theme);
          }

          final party = snapshot.data!;
          
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Join Party Section
                _buildJoinPartySection(theme),
                const SizedBox(height: AppConstants.largePadding),
                
                // Active Parties Section
                Text(
                  'Active Parties',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppConstants.defaultPadding),
                
                if (party.id.isEmpty)
                  _buildEmptyState(theme)
                else
                  _buildActiveParties([party], theme),
                
                const SizedBox(height: AppConstants.largePadding),
                
                // Popular Parties Section
                Text(
                  'Popular Parties',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppConstants.defaultPadding),
                _buildPopularParties(theme),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildJoinPartySection(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Join a Party',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            Text(
              'Enter a party code or scan a QR code to join an existing party.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _codeController,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      hintText: 'Enter party code',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                      ),
                      prefixIcon: const Icon(Icons.group_add),
                    ),
                    onSubmitted: (_) => _joinParty(),
                  ),
                ),
                const SizedBox(width: AppConstants.smallPadding),
                ElevatedButton(
                  onPressed: _joinParty,
                  child: const Text('Join'),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.smallPadding),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _showQRScanner,
                    icon: const Icon(Icons.qr_code_scanner),
                    label: const Text('Scan QR Code'),
                  ),
                ),
                const SizedBox(width: AppConstants.smallPadding),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _createParty,
                    icon: const Icon(Icons.add),
                    label: const Text('Create Party'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.largePadding),
        child: Column(
          children: [
            Icon(
              Icons.party_mode_outlined,
              size: 64,
              color: theme.colorScheme.onSurface.withOpacity(0.4),
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            Text(
              'No Active Parties',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppConstants.smallPadding),
            Text(
              'Create a party or join an existing one to start listening together!',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            ElevatedButton.icon(
              onPressed: _createParty,
              icon: const Icon(Icons.add),
              label: const Text('Create Your First Party'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveParties(List<Party> parties, ThemeData theme) {
    return Column(
      children: parties.map((party) => _buildPartyCard(party, theme)).toList(),
    );
  }

  Widget _buildPopularParties(ThemeData theme) {
    final popularParties = []; // TODO: Add getPopularParties() method to PartyService
    
    return Column(
      children: popularParties.take(3).map((party) => _buildPartyCard(party, theme)).toList(),
    );
  }

  Widget _buildPartyCard(Party party, ThemeData theme) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.smallPadding),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.secondary.withOpacity(0.1),
          child: Icon(
            Icons.party_mode,
            color: theme.colorScheme.secondary,
          ),
        ),
        title: Text(
          party.name,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${party.members.length} members • ${party.isPublic ? 'Public' : 'Private'}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            if (party.currentSong != null)
              Text(
                'Now playing: ${party.currentSong}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (party.isPublic)
              Icon(
                Icons.public,
                size: 16,
                color: theme.colorScheme.onSurface.withOpacity(0.4),
              ),
            const SizedBox(width: AppConstants.smallPadding),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: theme.colorScheme.onSurface.withOpacity(0.4),
            ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PartyLobbyScreen(party: party),
            ),
          );
        },
      ),
    );
  }

  // Removed old stub; async implementation is defined below

  void _showQRScanner() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Scan Party QR'),
          content: SizedBox(
            width: 300,
            height: 300,
            child: MobileScanner(
              onDetect: (capture) {
                final barcodes = capture.barcodes;
                if (barcodes.isNotEmpty) {
                  final code = barcodes.first.rawValue ?? '';
                  Navigator.of(context).pop();
                  _joinWithCode(code);
                }
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _createParty() {
    bool isPublic = true;
    final nameController = TextEditingController(text: 'My Party');
    String? coverUrl;

    showDialog(
      context: context,
      builder: (context) {
        final theme = Theme.of(context);
        return AlertDialog(
          title: const Text('Create Party'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Party name',
                  ),
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  title: const Text('Public party'),
                  value: isPublic,
                  onChanged: (v) {
                    isPublic = v;
                  },
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: 8),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Cover image URL (optional)',
                  ),
                  onChanged: (v) => coverUrl = v,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final party = await PartyService.createParty(
                  name: nameController.text.trim().isEmpty ? 'My Party' : nameController.text.trim(),
                  isPublic: isPublic,
                  coverImageUrl: coverUrl?.trim(),
                );
                if (!mounted) return;
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PartyLobbyScreen(party: party),
                  ),
                );
              },
              child: const Text('Create'),
            ),
          ],
        );
      },
    );
  }

  void _joinParty() async {
    final code = _codeController.text.trim();
    if (code.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a party code')),
      );
      return;
    }
    _joinWithCode(code);
  }

  void _joinWithCode(String code) async {
    final party = await PartyService.joinParty(code);
    if (!mounted) return;
    if (party == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Party not found')),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PartyLobbyScreen(party: party),
      ),
    );
  }
}