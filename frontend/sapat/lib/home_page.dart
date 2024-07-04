import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (index == 2) {
      Navigator.pushNamed(context, '/chat');
    } else if (index == 1) {
      Navigator.pushNamed(context, '/notification');
    } else if (index == 3) {
      Navigator.pushNamed(context, '/profile');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Mahmud',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profile'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout'),
              onTap: () {
                Navigator.pushNamed(context, '/login');
              },
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Builder(
                  builder: (context) => GestureDetector(
                    onTap: () {
                      Scaffold.of(context).openDrawer();
                    },
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.blue,
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Selamat Datang',
                              style:
                                  TextStyle(fontSize: 16, color: Colors.grey),
                            ),
                            Text(
                              'Mahmud',
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Koin Lamaran: 100',
                              style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari Pekerjaan',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(200),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(200),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xff51FFA2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(200),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 15),
                          ),
                          onPressed: () {},
                          child: Text(
                            'Paling Cocok',
                            style: TextStyle(fontSize: 16, color: Colors.black),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(200),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 15),
                          ),
                          onPressed: () {},
                          child: Text(
                            'Paling Baru',
                            style: TextStyle(
                                fontSize: 16, color: Colors.grey.shade400),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                JobPost(
                  timePosted: '19 menit yang lalu',
                  title:
                      'Dibutuhkan Hari ini, Cat Tembok Rumah. Depan SDN 5 Pasar Sini.',
                  description:
                      'Selamat pagi, hari ini saya membutuhkan beberapa lelaki perkasa untuk melaku...',
                  tags: ['Pria', 'Kerja Kasar', 'Ngecat'],
                  distance: 'Onsite - 3KM dari lokasi anda',
                  rating: 4.0,
                ),
                SizedBox(height: 10),
                JobPost(
                  timePosted: '19 menit yang lalu',
                  title: 'Virtual Assistant Dibutuhkan, Bisa Bahasa Inggris',
                  description:
                      'Kami membutuhkan seorang virtual assistant yang bisa berbahasa inggris...',
                  tags: ['Social Media', 'Assistant', 'bahasa inggris'],
                  distance: 'Remote',
                  rating: 4.0,
                ),
                SizedBox(height: 10),
                JobPost(
                  timePosted: '2 jam yang lalu',
                  title:
                      'Tertarik Buat Jaga Booth? Dapatkan Pengalaman Menjadi Barista Di Tempat Kami',
                  description:
                      'Kami akan membuka boot di event gebyar merdeka 313 pada hari jum’at nanti yan...',
                  tags: ['onsite', 'Booth', 'Wanita', 'Event'],
                  distance: '5KM dari lokasi anda',
                  rating: 4.5,
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: '',
          ),
        ],
        selectedItemColor: Color(0xff51FFA2),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
      ),
    );
  }
}

class JobPost extends StatelessWidget {
  final String timePosted;
  final String title;
  final String description;
  final List<String> tags;
  final String distance;
  final double rating;

  JobPost({
    required this.timePosted,
    required this.title,
    required this.description,
    required this.tags,
    required this.distance,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Di post $timePosted',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            SizedBox(height: 5),
            Text(
              title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              description,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            SizedBox(height: 5),
            Text(
              'Baca Lebih Lanjut',
              style: TextStyle(
                  fontSize: 14,
                  color: Colors.green,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Wrap(
              spacing: 8.0,
              children: tags
                  .map((tag) => Chip(
                        label: Text(tag),
                        backgroundColor: Color.fromARGB(255, 223, 236, 255),
                        side: BorderSide(color: Colors.transparent),
                      ))
                  .toList(),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.location_on, size: 16, color: Colors.grey),
                SizedBox(width: 5),
                Text(distance,
                    style: TextStyle(fontSize: 14, color: Colors.grey)),
              ],
            ),
            SizedBox(height: 10),
            Text("Dibutuhkan 20 koin untuk melamar",
                style: TextStyle(fontSize: 14, color: Colors.grey)),
            SizedBox(height: 10),
            Row(
              children: List.generate(5, (index) {
                return Icon(
                  index < rating ? Icons.star : Icons.star_border,
                  size: 20,
                  color: Colors.yellow,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
