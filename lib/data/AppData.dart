import 'package:flutter/material.dart';
import 'package:sevapay_admin/model/section_data.dart';

import '../model/service_item.dart';

class AppData{
  static List<SectionData> getSections() {
    return [
      SectionData(
        title: 'Recharge & Bill Payments',
        sectionIcon: Icons.phone_android,
        color: Colors.green,
        items: []
        // items: [
        //   ServiceItem(
        //     icon: Icons.phone_android,
        //     title: 'Mobile',
        //     description: 'Recharge mobile',
        //     onTap: () {
        //       // Get.to(() =>  RechargeScreen());
        //     },
        //     color: Colors.green,
        //   ),
        //   ServiceItem(
        //     icon: Icons.tv,
        //     title: 'DTH',
        //     description: 'Pay DTH bills',
        //     onTap: (){
        //       // Get.to(() => const DthScreen());
        //     },
        //     color: Colors.green,
        //   ),
        //   ServiceItem(
        //     icon: Icons.post_add,
        //     title: 'Postpaid',
        //     description: 'Pay postpaid bills',
        //     onTap: () {},
        //     color: Colors.green,
        //   ),
        //   ServiceItem(
        //     icon: Icons.electric_bolt,
        //     title: 'Electricity',
        //     description: 'Pay electricity bills',
        //     onTap: () => print('Electricity Bill'),
        //     color: Colors.green,
        //   ),
        //   ServiceItem(
        //     icon: Icons.water_drop,
        //     title: 'Water',
        //     description: 'Pay water bills',
        //     onTap: () => print('Water Bill'),
        //     color: Colors.green,
        //   ),
        //   ServiceItem(
        //     icon: Icons.gas_meter,
        //     title: 'Gas',
        //     description: 'Pay gas bills',
        //     onTap: () => print('Gas Bill'),
        //     color: Colors.green,
        //   ),
        //   ServiceItem(
        //     icon: Icons.broadcast_on_personal,
        //     title: 'Broadband',
        //     description: 'Pay broadband bills',
        //     onTap: () => print('Broadband Bill'),
        //     color: Colors.green,
        //   ),
        //   ServiceItem(
        //     icon: Icons.cable,
        //     title: 'Cable TV',
        //     description: 'Pay cable TV bills',
        //     onTap: () => print('Cable TV Bill'),
        //     color: Colors.green,
        //   ),
        //   ServiceItem(
        //     icon: Icons.card_membership,
        //     title: 'Credit Card',
        //     description: 'Pay credit card bills',
        //     onTap: () => print('Credit Card Bill'),
        //     color:Colors.green,
        //   ),
        //   ServiceItem(
        //     icon: Icons.add_card_sharp,
        //     title: 'LIC',
        //     description: 'Pay LIC Bills',
        //     onTap: () => print('LIC Bill'),
        //     color:Colors.green,
        //   ),
        //   ServiceItem(
        //     icon: Icons.airline_seat_individual_suite,
        //     title: 'Insurance',
        //     description: 'Pay insurance bills',
        //     onTap: () => print('Insurance Bill'),
        //     color:Colors.green,
        //   ),
        //   ServiceItem(
        //     icon: Icons.attach_money_rounded,
        //     title: 'Loan Repayment',
        //     description: 'Pay loan repayment',
        //     onTap: () => print('Loan Repayment Bill'),
        //     color:Colors.green,
        //   ),
        // ],
      ),
      SectionData(
        title: 'Shopping',
        sectionIcon: Icons.shopping_bag,
        color: Colors.blue,
        items: [
          ServiceItem(
            icon: Icons.shopping_bag,
            title: 'Flipkart',
            description: 'Online shopping',
            onTap: () {

            },
            color: Colors.blue,
          ),
          ServiceItem(
            icon: Icons.shopping_cart,
            title: 'Amazon',
            description: 'Everything store',
            onTap: () => print('Amazon tapped'),
            color: Colors.blue,
          ),
          ServiceItem(
            icon: Icons.store,
            title: 'Meesho',
            description: 'Social commerce',
            onTap: () => print('Meesho tapped'),
            color: Colors.blue,
          ),
          ServiceItem(
            icon: Icons.local_mall,
            title: 'Myntra',
            description: 'Fashion shopping',
            onTap: () => print('Myntra tapped'),
            color: Colors.blue,
          ),
          ServiceItem(
            icon: Icons.sports_esports,
            title: 'Snapdeal',
            description: 'Deals & offers',
            onTap: () => print('Snapdeal tapped'),
            color: Colors.blue,
          ),
          ServiceItem(
            icon: Icons.book,
            title: 'A to Z',
            description: 'All store',
            onTap: () => print('A to Z tapped'),
            color: Colors.blue,
          ),
        ],
      ),

      // 🍔 Food Delivery Section
      SectionData(
        title: 'Food & Grocery',
        sectionIcon: Icons.fastfood,
        color: Colors.redAccent,
        items: [
          ServiceItem(
            icon: Icons.restaurant,
            title: 'Zomato',
            description: 'Order food online',
            onTap: () => print('Zomato tapped'),
            color: Colors.redAccent,
          ),
          ServiceItem(
            icon: Icons.local_grocery_store,
            title: 'Flipkart Supermart',
            description: 'Groceries & daily needs',
            onTap: () => print('Flipkart Supermart tapped'),
            color: Colors.redAccent,
          ),
          ServiceItem(
            icon: Icons.shopping_bag,
            title: 'JioMart',
            description: 'Online grocery shopping',
            onTap: () => print('JioMart tapped'),
            color: Colors.redAccent,
          ),
          ServiceItem(
            icon: Icons.shopping_cart,
            title: 'BigBasket',
            description: 'Online grocery delivery',
            onTap: () => print('BigBasket tapped'),
            color: Colors.redAccent,
          ),
        ],
      ),

      // 🏨 Hotel Booking Section
      SectionData(
        title: 'Hotel Booking',
        sectionIcon: Icons.hotel,
        color: Colors.purple,
        items: [
          ServiceItem(
            icon: Icons.hotel,
            title: 'Booking.com',
            description: 'Book hotels',
            onTap: () => print('Hotel Booking tapped'),
            color: Colors.purple,
          ),
          ServiceItem(
            icon: Icons.bed,
            title: 'OYO',
            description: 'Budget hotels',
            onTap: () => print('OYO tapped'),
            color: Colors.purple,
          ),
          ServiceItem(
            icon: Icons.flight,
            title: 'MakeMyTrip',
            description: 'Plan your trip',
            onTap: () => print('MakeMyTrip tapped'),
            color: Colors.purple,
          ),
          ServiceItem(
            icon: Icons.airplanemode_active,
            title: 'Goibibo',
            description: 'Book flights and hotels',
            onTap: () => print('Goibibo tapped'),
            color: Colors.purple,
          ),
        ],
      ),

      // 🎟️ Ticket Booking
      SectionData(
        title: 'Ticket Booking',
        sectionIcon: Icons.airplane_ticket,
        color: Colors.blue,
        items: [
          ServiceItem(
            icon: Icons.bus_alert,
            title: 'RedBus',
            description: 'Book bus tickets',
            onTap: () => print('RedBus tapped'),
            color: Colors.blue,
          ),
          ServiceItem(
            icon: Icons.train,
            title: 'Ixigo',
            description: 'Book trains and hotels',
            onTap: () => print('Ixigo tapped'),
            color: Colors.blue,
          ),
          ServiceItem(
            icon: Icons.flight,
            title: 'EaseMyTrip',
            description: 'Plan your trip',
            onTap: () => print('EaseMyTrip tapped'),
            color: Colors.blue,
          ),
          ServiceItem(
            icon: Icons.movie,
            title: 'BookMyShow',
            description: 'Book movie tickets',
            onTap: () => print('BookMyShow tapped'),
            color: Colors.blue,
          ),
        ],
      ),
      SectionData(
        title: 'Investment & Trading',
        sectionIcon: Icons.trending_up,
        color: Colors.teal,
        items: [
          ServiceItem(
            icon: Icons.trending_up,
            title: 'Zerodha',
            description: 'Stock trading',
            onTap: () => print('Zerodha tapped'),
            color: Colors.teal,
          ),
          ServiceItem(
            icon: Icons.pie_chart,
            title: 'Upstox',
            description: 'Invest in stocks',
            onTap: () => print('Upstox tapped'),
            color: Colors.teal,
          ),
          ServiceItem(
            icon: Icons.show_chart,
            title: 'Groww',
            description: 'Mutual funds and stocks',
            onTap: () => print('Groww tapped'),
            color: Colors.teal,
          ),
          ServiceItem(
            icon: Icons.bar_chart,
            title: '5Paisa',
            description: 'Online trading',
            onTap: () => print('5Paisa tapped'),
            color: Colors.teal,
          ),
          ServiceItem(
            icon: Icons.multiline_chart,
            title: 'Angel One',
            description: 'Stock trading',
            onTap: () => print('Angel One tapped'),
            color: Colors.teal,
          ),
        ],
      ),

      SectionData(
        title: 'Insurance',
        sectionIcon: Icons.shield,
        color: Colors.cyan,
        items: [
          ServiceItem(
            icon: Icons.health_and_safety,
            title: 'Health Insurance',
            description: 'Cover medical expenses',
            onTap: () => print('Health Insurance tapped'),
            color: Colors.cyan,
          ),
          ServiceItem(
            icon: Icons.family_restroom,
            title: 'Term Insurance',
            description: 'Protect loved ones',
            onTap: () => print('Term Insurance tapped'),
            color: Colors.cyan,
          ),
          ServiceItem(
            icon: Icons.directions_car,
            title: 'Car Insurance',
            description: 'Protect your vehicle',
            onTap: () => print('Car Insurance tapped'),
            color: Colors.cyan,
          ),
          ServiceItem(
            icon: Icons.two_wheeler,
            title: 'Two-Wheeler Insurance',
            description: 'Cover your bike',
            onTap: () => print('Two-Wheeler Insurance tapped'),
            color: Colors.cyan,
          ),
          ServiceItem(
            icon: Icons.flight_takeoff,
            title: 'Travel Insurance',
            description: 'Travel with safety',
            onTap: () => print('Travel Insurance tapped'),
            color: Colors.cyan,
          ),
        ],
      ),

      // 💳 Loan Section
      SectionData(
        title: 'Loans',
        sectionIcon: Icons.account_balance,
        color: Colors.green,
        items: [
          ServiceItem(
            icon: Icons.person,
            title: 'Personal Loan',
            description: 'Easy personal loans',
            onTap: () => print('Personal Loan tapped'),
            color: Colors.green,
          ),
          ServiceItem(
            icon: Icons.directions_car,
            title: 'Car Loan',
            description: 'Finance your car',
            onTap: () => print('Car Loan tapped'),
            color: Colors.green,
          ),
          ServiceItem(
            icon: Icons.business,
            title: 'Business Loan',
            description: 'Expand your business',
            onTap: () => print('Business Loan tapped'),
            color: Colors.green,
          ),
          ServiceItem(
            icon: Icons.home,
            title: 'Home Loan',
            description: 'Buy your dream home',
            onTap: () => print('Home Loan tapped'),
            color: Colors.green,
          ),
        ],
      ),
      SectionData(
        title: 'Apply Credit Card',
        sectionIcon: Icons.credit_card,
        color: Colors.blue,
        items: [
          ServiceItem(
            icon: Icons.comment_bank,
            title: 'HDFC',
            description: 'Get Credit Card',
            onTap: () => print('HDFC tapped'),
            color: Colors.blue,
          ),
          ServiceItem(
            icon: Icons.house_siding,
            title: 'ICICI',
            description: 'Get Credit Card',
            onTap: () => print('ICICI tapped'),
            color: Colors.blue,
          ),
          ServiceItem(
            icon: Icons.business,
            title: 'SBI',
            description: 'Get Credit Card',
            onTap: () => print('SBI tapped'),
            color: Colors.blue,
          ),
          ServiceItem(
            icon: Icons.home,
            title: 'PNB',
            description: 'Get Credit Card',
            onTap: () => print('PNB tapped'),
            color: Colors.blue,
          ),
        ],
      ),
    ];
  }
}
