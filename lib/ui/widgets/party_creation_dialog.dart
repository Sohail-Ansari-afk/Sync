import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../../constants/app_constants.dart';
import '../../services/party_service.dart';
import '../../models/party.dart';

class PartyCreationDialog extends StatefulWidget {
  final String? reelId;
  final String? trackTitle;
  final String? artistName;

  const PartyCreationDialog({
    super.key,
    this.reelId,
    this.trackTitle,
    this.artistName,
  });

  @override
  State<PartyCreationDialog> createState() => _PartyCreationDialogState();
}

class _PartyCreationDialogState extends State<PartyCreationDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  bool _isPublic = true;
  bool _isLoading = false;
  Party? _createdParty;

  @override
  void initState() {
    super.initState();
    _nameController.text = _generateDefaultName();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  String _generateDefaultName() {
    if (widget.trackTitle != null && widget.artistName != null) {
      return '${widget.artistName} - ${widget.trackTitle} Party';
    }
    return 'Music Party';
  }

  void _createParty() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final party = await PartyService.createParty(
        name: _nameController.text.trim(),
        isPublic: _isPublic,
      );
      
      setState(() {
        _createdParty = party;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      _showErrorSnackBar('Failed to create party');
    }
  }

  void _shareParty() {
    if (_createdParty != null) {
      Share.share(
        'Join my music party "${_createdParty!.name}"!\nParty Code: ${_createdParty!.code}\nDownload Music Reels app to join!',
        subject: 'Join my music party!',
      );
    }
  }

  void _joinParty() {
    if (_createdParty != null) {
      Navigator.of(context).pop();
      Navigator.of(context).pushNamed('/party-lobby', arguments: _createdParty);
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Container(
        width: size.width * 0.9,
        constraints: BoxConstraints(
          maxHeight: size.height * 0.8,
        ),
        child: _createdParty == null ? _buildCreationForm(theme) : _buildPartyCreated(theme),
      ),
    );
  }

  Widget _buildCreationForm(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.largePadding),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  Icons.party_mode,
                  color: theme.colorScheme.primary,
                  size: 28,
                ),
                const SizedBox(width: AppConstants.smallPadding),
                Text(
                  'Start Party',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            
            const SizedBox(height: AppConstants.largePadding),
            
            // Party Name Field
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Party Name',
                prefixIcon: Icon(Icons.edit),
                hintText: 'Enter party name',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a party name';
                }
                if (value.trim().length < 3) {
                  return 'Party name must be at least 3 characters';
                }
                return null;
              },
            ),
            
            const SizedBox(height: AppConstants.largePadding),
            
            // Public/Private Selection
            Text(
              'Party Type',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppConstants.smallPadding),
            
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Public Party'),
                    subtitle: const Text('Anyone with the code can join'),
                    value: _isPublic,
                    onChanged: (value) => setState(() => _isPublic = value),
                    secondary: Icon(
                      Icons.public,
                      color: _isPublic ? theme.colorScheme.primary : theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  SwitchListTile(
                    title: const Text('Private Party'),
                    subtitle: const Text('Only invited members can join'),
                    value: !_isPublic,
                    onChanged: (value) => setState(() => _isPublic = !value),
                    secondary: Icon(
                      Icons.lock,
                      color: !_isPublic ? theme.colorScheme.primary : theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: AppConstants.largePadding),
            
            // Create Button
            SizedBox(
              height: AppConstants.minTouchTarget,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _createParty,
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                  ),
                ),
                child: _isLoading
                  ? SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Text(
                      'Create Party',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPartyCreated(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.largePadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Success Header
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Icon(
              Icons.check_circle,
              color: theme.colorScheme.primary,
              size: 40,
            ),
          ),
          
          const SizedBox(height: AppConstants.largePadding),
          
          Text(
            'Party Created!',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          
          const SizedBox(height: AppConstants.smallPadding),
          
          Text(
            _createdParty!.name,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: AppConstants.largePadding),
          
          // Party Code
          Container(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            ),
            child: Column(
              children: [
                Text(
                  'Party Code',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: AppConstants.smallPadding),
                Text(
                  _createdParty!.code,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: AppConstants.largePadding),
          
          // QR Code
          Container(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppConstants.borderRadius),
              border: Border.all(
                color: theme.colorScheme.outline.withOpacity(0.2),
              ),
            ),
            child: QrImageView(
              data: 'musicreels://party/${_createdParty!.code}',
              version: QrVersions.auto,
              size: 150.0,
            ),
          ),
          
          const SizedBox(height: AppConstants.largePadding),
          
          // Action Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _shareParty,
                  icon: const Icon(Icons.share),
                  label: const Text('Share'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.colorScheme.primary,
                    side: BorderSide(color: theme.colorScheme.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppConstants.defaultPadding),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _joinParty,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Join Party'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

