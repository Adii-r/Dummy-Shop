import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  Widget buildCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: const Color(0xff6FCF97),
            size: 34,
          ),

          const SizedBox(height: 18),

          Text(
            value,
            style: const TextStyle(
              fontFamily: "Poppins",
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            title,
            style: TextStyle(
              fontFamily: "Poppins",
              color: Colors.grey.shade700,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget activityTile(
      IconData icon,
      Color color,
      String title,
      String subtitle,
      ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(.15),
        child: Icon(
          icon,
          color: color,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontFamily: "Poppins",
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontFamily: "Poppins",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [

                const Expanded(
                  child: Text(
                    "Dashboard",
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage(
                    "https://dummyjson.com/icon/emilys/128",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            Row(
              children: [

                Expanded(
                  child: buildCard(
                    title: "Total Products",
                    value: "194",
                    icon: Icons.inventory_2_outlined,
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: buildCard(
                    title: "Registered Users",
                    value: "1,245",
                    icon: Icons.people_outline,
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: buildCard(
                    title: "Total Posts",
                    value: "326",
                    icon: Icons.article_outlined,
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: buildCard(
                    title: "Open Carts",
                    value: "18",
                    icon: Icons.shopping_cart_outlined,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Expanded(
                  flex: 3,
                  child: Container(
                    height: 420,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        const Text(
                          "Products Added / Week",
                          style: TextStyle(
                            fontFamily: "Poppins",
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 30),

                        Expanded(
                          child: BarChart(
                            BarChartData(
                              borderData:
                              FlBorderData(show: false),

                              gridData:
                              FlGridData(show: false),

                              titlesData: FlTitlesData(
                                topTitles:
                                AxisTitles(
                                  sideTitles:
                                  SideTitles(
                                    showTitles:
                                    false,
                                  ),
                                ),
                                rightTitles:
                                AxisTitles(
                                  sideTitles:
                                  SideTitles(
                                    showTitles:
                                    false,
                                  ),
                                ),
                                leftTitles:
                                AxisTitles(
                                  sideTitles:
                                  SideTitles(
                                    showTitles:
                                    true,
                                  ),
                                ),
                                bottomTitles:
                                AxisTitles(
                                  sideTitles:
                                  SideTitles(
                                    showTitles:
                                    true,
                                    getTitlesWidget:
                                        (value, meta) {

                                      const days = [
                                        "Mon",
                                        "Tue",
                                        "Wed",
                                        "Thu",
                                        "Fri",
                                        "Sat",
                                        "Sun"
                                      ];

                                      return Padding(
                                        padding:
                                        const EdgeInsets.only(
                                          top: 5,
                                        ),
                                        child: Text(
                                          days[value.toInt()],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),

                              barGroups: [

                                BarChartGroupData(
                                  x: 0,
                                  barRods: [
                                    BarChartRodData(
                                      toY: 5,
                                      color: const Color(
                                        0xff6FCF97,
                                      ),
                                    )
                                  ],
                                ),

                                BarChartGroupData(
                                  x: 1,
                                  barRods: [
                                    BarChartRodData(
                                      toY: 8,
                                      color: const Color(
                                        0xff6FCF97,
                                      ),
                                    )
                                  ],
                                ),

                                BarChartGroupData(
                                  x: 2,
                                  barRods: [
                                    BarChartRodData(
                                      toY: 4,
                                      color: const Color(
                                        0xff6FCF97,
                                      ),
                                    )
                                  ],
                                ),

                                BarChartGroupData(
                                  x: 3,
                                  barRods: [
                                    BarChartRodData(
                                      toY: 10,
                                      color: const Color(
                                        0xff6FCF97,
                                      ),
                                    )
                                  ],
                                ),

                                BarChartGroupData(
                                  x: 4,
                                  barRods: [
                                    BarChartRodData(
                                      toY: 6,
                                      color: const Color(
                                        0xff6FCF97,
                                      ),
                                    )
                                  ],
                                ),

                                BarChartGroupData(
                                  x: 5,
                                  barRods: [
                                    BarChartRodData(
                                      toY: 12,
                                      color: const Color(
                                        0xff6FCF97,
                                      ),
                                    )
                                  ],
                                ),

                                BarChartGroupData(
                                  x: 6,
                                  barRods: [
                                    BarChartRodData(
                                      toY: 7,
                                      color: const Color(
                                        0xff6FCF97,
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 25),

                Expanded(
                  flex: 2,
                  child: Container(
                    height: 420,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        const Text(
                          "Recent Activity",
                          style: TextStyle(
                            fontFamily: "Poppins",
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        activityTile(
                          Icons.add_box_outlined,
                          Colors.green,
                          "Added iPhone 16",
                          "2 minutes ago",
                        ),

                        activityTile(
                          Icons.person_add_alt,
                          Colors.blue,
                          "New user registered",
                          "10 minutes ago",
                        ),

                        activityTile(
                          Icons.post_add,
                          Colors.orange,
                          "New community post",
                          "25 minutes ago",
                        ),

                        activityTile(
                          Icons.shopping_cart_checkout,
                          Colors.purple,
                          "Cart checked out",
                          "1 hour ago",
                        ),

                        activityTile(
                          Icons.delete_outline,
                          Colors.red,
                          "Product removed",
                          "2 hours ago",
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}