import 'package:flutter/material.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('National Leaderboard'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildTopThree(),
          Expanded(child: _buildRankList()),
        ],
      ),
    );
  }

  Widget _buildTopThree() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _buildPodium(2, 'Aryan K.', '890 pts', 80),
          _buildPodium(1, 'Sneha R.', '950 pts', 110),
          _buildPodium(3, 'Rahul M.', '875 pts', 60),
        ],
      ),
    );
  }

  Widget _buildPodium(int rank, String name, String score, double height) {
    return Column(
      children: [
        CircleAvatar(
          radius: rank == 1 ? 40 : 30,
          backgroundColor: const Color(0xFF1D2136),
          child: Text(name[0], style: const TextStyle(fontSize: 24)),
        ),
        const SizedBox(height: 8),
        Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(score, style: const TextStyle(color: Color(0xFF00FF88), fontSize: 12)),
        const SizedBox(height: 12),
        Container(
          width: 60,
          height: height,
          decoration: BoxDecoration(
            color: const Color(0xFF1D2136),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            border: rank == 1 ? Border.all(color: const Color(0xFF00FF88)) : null,
          ),
          alignment: Alignment.center,
          child: Text('#$rank', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildRankList() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: 10,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1D2136),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Text('#${index + 4}', style: const TextStyle(color: Colors.grey)),
              const SizedBox(width: 16),
              const CircleAvatar(radius: 18, backgroundColor: Colors.white10),
              const SizedBox(width: 16),
              const Expanded(child: Text('Athlete Name')),
              const Text('820 pts', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        );
      },
    );
  }
}
