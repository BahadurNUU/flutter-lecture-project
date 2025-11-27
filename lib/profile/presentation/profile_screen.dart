import 'package:flutter/material.dart';
import '../data/profile_service.dart';
import '../model/profile_model.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback onLogout;

  const ProfileScreen({super.key, required this.onLogout});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ProfileService _service = ProfileService();
  Profile? _profile;
  bool _loading = true;
  bool _editing = false;

  late TextEditingController _nameCtrl;
  late TextEditingController _bioCtrl;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final data = await _service.fetchProfile();
    setState(() {
      _profile = data;
      _loading = false;
    });

    _nameCtrl = TextEditingController(text: data.name);
    _bioCtrl = TextEditingController(text: data.bio);
  }

  Future<void> _save() async {
    if (_profile == null) return;

    final updated = _profile!.copyWith(
      name: _nameCtrl.text,
      bio: _bioCtrl.text,
    );

    await _service.updateProfile(updated);

    setState(() {
      _profile = updated;
      _editing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: widget.onLogout,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _avatarSection(),
            const SizedBox(height: 24),
            _editing ? _editForm() : _infoSection(),
            const SizedBox(height: 32),
            _settingsSection(),
          ],
        ),
      ),
    );
  }

  Widget _avatarSection() {
    return Column(
      children: [
        CircleAvatar(
          radius: 55,
          backgroundImage: NetworkImage(_profile!.avatarUrl),
        ),
        const SizedBox(height: 16),
        Text(
          _profile!.name,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _infoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Bio", style: _headerStyle()),
        const SizedBox(height: 6),
        Text(_profile!.bio),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () => setState(() => _editing = true),
          child: const Text("Edit Profile"),
        )
      ],
    );
  }

  Widget _editForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Edit Name", style: _headerStyle()),
        const SizedBox(height: 6),
        TextField(controller: _nameCtrl),

        const SizedBox(height: 16),
        Text("Edit Bio", style: _headerStyle()),
        const SizedBox(height: 6),
        TextField(
          controller: _bioCtrl,
          maxLines: 3,
        ),

        const SizedBox(height: 16),
        Row(
          children: [
            ElevatedButton(
              onPressed: _save,
              child: const Text("Save"),
            ),
            const SizedBox(width: 12),
            TextButton(
              onPressed: () => setState(() => _editing = false),
              child: const Text("Cancel"),
            ),
          ],
        ),
      ],
    );
  }

  Widget _settingsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Settings", style: _headerStyle()),
        const SizedBox(height: 6),

        ListTile(
          leading: const Icon(Icons.lock),
          title: const Text("Privacy"),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.notifications),
          title: const Text("Notifications"),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.color_lens),
          title: const Text("Appearance"),
          onTap: () {},
        ),
      ],
    );
  }

  TextStyle _headerStyle() =>
      const TextStyle(fontSize: 16, fontWeight: FontWeight.w600);
}
