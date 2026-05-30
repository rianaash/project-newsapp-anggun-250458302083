import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_appgetx/data/category.dart';
import 'package:news_appgetx/main.dart';
import 'package:news_appgetx/models/article.dart';
import 'package:news_appgetx/widgets/featured_card.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  final searchController = TextEditingController();
  int _pilihindex = 0;

  @override
  void dispose(){
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<String> kategori = dummyKategori;

    return Scaffold(
      appBar: AppBar(
        title: Text("News App Nayya", style:  GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(onPressed: (){}, icon: Icon(Icons.notifications_none_rounded),
            tooltip: 'Notifikasi',),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(onPressed: (){}, icon: Icon(Icons.logout_rounded),
            tooltip: 'Logout',),
          )
        ],
      ),
      backgroundColor: MainApp.navy,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text("Selamat Datang, Mau Baca Apa Hari Ini?", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),),
          SizedBox(height: 20,),
          TextField(
            controller: searchController,
            decoration: InputDecoration(
              fillColor: Colors.white,
              filled: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              hintText: 'Cari berita...',
              prefixIcon: Icon(Icons.search_rounded),
              suffixIcon: IconButton(onPressed: (){}, icon: Icon(Icons.tune_rounded),
              tooltip: 'Filter',)
            ),
          ),
          SizedBox(height: 25,),
          SizedBox(
            height: 45,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              primary: false,
              itemBuilder: (context, index){
                final bool isSelected = _pilihindex == index;
                return FilterChip(
                  selected: isSelected,
                  label: Text(kategori[index], style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),), 
                  onSelected: (selected){
                    setState(() {
                      _pilihindex = index;
                    });
                  },
                  showCheckmark: false,
                  selectedColor: MainApp.beige.withValues(alpha: 0.1),
                  labelStyle: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: isSelected ? MainApp.beige : Colors.pink.shade400),
                  side: BorderSide(color: MainApp.beige.withValues(alpha: 0.1)),
                  backgroundColor: Colors.white10,
                );
              }, 
              separatorBuilder: (context, index) => SizedBox(width: 12,), 
              itemCount: kategori.length,
            ),
          ),
          SizedBox(height: 18,),
          FeaturedCard(title: 'Berita terkini', subtitle: 'Berita terbaru dan paling populer', onTap: (){}),
          SizedBox(height: 18,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Terbaru', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: MainApp.navy),),
              TextButton(onPressed: (){}, child: Text('Lihat semua', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey.shade600),))
            ],
          ),
          SizedBox(height: 10,),
          GridView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.85),
            itemBuilder: (context, index) {
              final article : article,
              onTap : () {
                Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (context)
                ));
              };
            }
          )
        ],
      )
    );
  }
}