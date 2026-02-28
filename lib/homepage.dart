import 'package:flutter/material.dart';
import 'package:laundry_app/wash_fold.dart';

class Home_screen extends StatelessWidget {


@override
  Widget build(BuildContext context) {
  return Scaffold(
   backgroundColor: Colors.white,

    bottomNavigationBar: BottomNavigationBar(
   currentIndex: 0,
   selectedItemColor: const Color(0xFF2EC4B6),
   unselectedItemColor: Colors.grey,
   items: const [
     BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
     BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: "Orders"),
     BottomNavigationBarItem(icon: Icon(Icons.wallet), label: "Wallet"),
     BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
],
),

    body: SafeArea(
    child: SingleChildScrollView(
    padding: const EdgeInsets.all(16),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
children: [


Row(
   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
Column(
      crossAxisAlignment: CrossAxisAlignment.start,
    children: const [
Row(
     children: [
     Icon(Icons.location_on, color: Color(0xFF2EC4B6)),
         SizedBox(width: 4),
     Text( "Hometown",
     style: TextStyle(
    fontWeight: FontWeight.bold, fontSize: 16),
),
],
),
    Text("kokkat Building, thrissur,kerala ",
      style: TextStyle(color: Colors.grey, fontSize: 12)),
   ],
),
   Row(
      children: const [
      Icon(Icons.shopping_cart_outlined),
SizedBox(width: 16),
     Icon(Icons.notifications_none),
],
     )
  ],
),

const SizedBox(height: 24),

const Text(
"Hey Sam!",
     style: TextStyle(
       color: Color(0xFF2EC4B6),
      fontWeight: FontWeight.bold,
),
),
     const SizedBox(height: 6),
    const Text("What would you like to wash today?",
     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),

        const SizedBox(height: 20),


Row(
     mainAxisAlignment: MainAxisAlignment.spaceAround,
children: [


ServiceItem(
            icon: Icons.local_laundry_service,
             label: "Wash & Fold",
             color: const Color(0xFFE8F8F5),
              onTap: () {
               Navigator.push(
                 context, MaterialPageRoute(builder: (_) =>  Wash_Fold(),
         ),
     );
     },
  ),

   ServiceItem(
           icon: Icons.iron,
           label: "Wash & Iron",
           color: const Color(0xFFEAF6FF),
),
    ServiceItem(
            icon: Icons.dry_cleaning,
            label: "Dry Cleaning",
            color: const Color(0xFFFCEEFF),
),
       ServiceItem(
            icon: Icons.bed,
             label: "Bed & Bath",
             color: const Color(0xFFFFF1E6),
),
  ],
),

    const SizedBox(height: 24),


Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
           decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
           colors: [Color(0xFF2EC4B6), Color(0xFF0FB9B1)],
),
),
       child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
       children: [
       const Text("Get ₹100 Off on Your\nFirst Order",
       style: TextStyle(
        color: Colors.white,
           fontSize: 18, fontWeight: FontWeight.bold),
),
        const SizedBox(height: 6),
         const Text("on your order above ₹299", style: TextStyle(color: Colors.white70),
),
         const SizedBox(height: 12),
ElevatedButton(
          style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,foregroundColor: Colors.black,
),
           onPressed: () {},
           child: const Text("Order Now"),
),
 ],
   ),
),

          const SizedBox(height: 30),
  const Text("Special Services",
     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
),
      const SizedBox(height: 16),

GridView.count(
           shrinkWrap: true,
           physics: const NeverScrollableScrollPhysics(),
  crossAxisCount: 4, mainAxisSpacing: 16, crossAxisSpacing: 16,
children: const [
            SpecialService(icon: Icons.local_fire_department, label: "Stain"),
            SpecialService(icon: Icons.handshake, label: "Handwash"),
            SpecialService(icon: Icons.iron, label: "Ironing"),
            SpecialService(icon: Icons.cleaning_services, label: "Shoes"),
            SpecialService(icon: Icons.layers, label: "Blankets"),
            SpecialService(icon: Icons.home, label: "Home Items"),
            SpecialService(icon: Icons.checkroom, label: "Ethnic Wears"),
            SpecialService(icon: Icons.shopping_bag, label: "Bags"),
],
   ),
   ],
),
),
),
);
}
}

class ServiceItem extends StatelessWidget {
         final IconData icon;
         final String label;
         final Color color;
         final VoidCallback? onTap;

const ServiceItem({
           super.key,
           required this.icon,
           required this.label,
           required this.color,
           this.onTap,
});

@override
Widget build(BuildContext context) {
                return GestureDetector(
                onTap: onTap,
                 child: Column(
children: [
       Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Icon(icon, size: 28),
),
const SizedBox(height: 6),
              Text(label, textAlign: TextAlign.center),
],
),
);
}
}


class SpecialService extends StatelessWidget {
        final IconData icon;
         final String label;

  const SpecialService({
super.key,
required this.icon,
required this.label,
});

@override
Widget build(BuildContext context) {
return Column(
      children: [
     Container(
           padding: const EdgeInsets.all(14),
           decoration: BoxDecoration(
           border: Border.all(color: Colors.grey.shade300),
           shape: BoxShape.circle,
),
          child: Icon(icon),
),
const SizedBox(height: 6),
                   Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12),
),
  ],
    );
}
}