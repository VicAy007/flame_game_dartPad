import 'package:material_ui/material_ui.dart';

class CollapsingAppBarPage extends StatelessWidget {
  const CollapsingAppBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true, // garde la barre compacte visible en haut
            floating: false,
            flexibleSpace: const FlexibleSpaceBar(
              title: Text('Boutique'),
              collapseMode: CollapseMode.parallax,
              background: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.indigo, Colors.indigoAccent],
                  ),
                ),
              ),
            ),
          ),
          SliverList.builder(
            itemCount: 30,
            itemBuilder: (context, index) =>
                ListTile(title: Text('Article #${index + 1}')),
          ),
        ],
      ),
    );
  }
}
