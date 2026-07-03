//
//  HomeView.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 26/06/26.
//

import SwiftUI

struct HomeView: View {

    var body: some View {
        ZStack(alignment: .bottom) {
            Color(.systemGray6)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {

                VStack(spacing: 22) {

                    HomeHeaderView()

                    ProgressCardView()

                    VStack(spacing: 18) {

                        SectionHeaderView(
                            title: "Quick Actions",
                            action: "See All"
                        )
        
                        LazyVGrid(
                            columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ],
                            spacing: 18
                        ) {

                            QuickActionCard(
                                icon: "creditcard.fill",
                                iconColor: .green,
                                title: "Payments",
                                subtitle: "Send & Receive"
                            )

                            QuickActionCard(
                                icon: "chart.line.uptrend.xyaxis",
                                iconColor: .orange,
                                title: "Investments",
                                subtitle: "Track Portfolio"
                            )

                            QuickActionCard(
                                icon: "gift.fill",
                                iconColor: .pink,
                                title: "Rewards",
                                subtitle: "Claim Points"
                            )

                            QuickActionCard(
                                icon: "gearshape.fill",
                                iconColor: .blue,
                                title: "Settings",
                                subtitle: "Preferences"
                            )
                        }
                    }

                    VStack(spacing: 18) {

                        SectionHeaderView(
                            title: "Recent Activity",
                            action: "View History"
                        )

                        RecentActivityCard(
                            icon: "arrow.up",
                            iconColor: .red,
                            title: "Transfer to John",
                            time: "2 hours ago",
                            amount: "-$250.00",
                            amountColor: .red
                        )

                        RecentActivityCard(
                            icon: "arrow.down",
                            iconColor: .green,
                            title: "Salary Deposit",
                            time: "1 day ago",
                            amount: "+$3,200.00",
                            amountColor: .green
                        )
                    }

                    Spacer(minLength: 120)
                }
                .padding()
            }

            CustomTabBar()
        }
    }
}

struct HomeHeaderView: View {

    var body: some View {

        HStack(alignment: .top) {

            VStack(alignment: .leading, spacing: 8) {

                Text("Good Morning")
                    .font(.title3)
                    .foregroundColor(.gray)

                Text("Sarah Johnson")
                    .font(.system(size: 40, weight: .bold))
            }

            Spacer()

            Button {

            } label: {

                Image(systemName: "bell")
                    .font(.title2)
                    .foregroundColor(.black)
            }
        }
    }
}

struct ProgressCardView: View {

    var body: some View {

        HStack {

            VStack(alignment: .leading, spacing: 10) {

                Text("Your Progress")
                    .font(.title2.bold())
                    .foregroundColor(.white)

                Text("Keep up the great work!")
                    .foregroundColor(.white.opacity(0.9))
            }

            Spacer()

            ZStack {

                Circle()
                    .stroke(.white.opacity(0.3), lineWidth: 6)

                Circle()
                    .trim(from: 0, to: 0.75)
                    .stroke(.white,
                            style: StrokeStyle(lineWidth: 6,
                                               lineCap: .round))
                    .rotationEffect(.degrees(-90))

                Text("75%")
                    .font(.headline)
                    .foregroundColor(.white)
            }
            .frame(width: 78,height: 78)
        }
        .padding(22)
        .background(
            LinearGradient(
                colors: [
                    Color.purple,
                    Color.blue
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .cornerRadius(28)
    }
}

struct SectionHeaderView: View {

    let title: String
    let action: String

    var body: some View {

        HStack {

            Text(title)
                .font(.title2.bold())

            Spacer()

            Text(action)
                .font(.title3)
                .foregroundColor(.purple)
        }
    }
}

struct QuickActionCard: View {

    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String

    var body: some View {

        VStack(alignment: .leading, spacing: 20) {

            HStack {

                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(iconColor)

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }

            VStack(alignment: .leading, spacing: 6) {

                Text(title)
                    .font(.title2.bold())

                Text(subtitle)
                    .foregroundColor(.gray)
            }
        }
        .padding(20)
        .frame(height: 160)
        .background(Color.white)
        .cornerRadius(24)
        .shadow(color: .black.opacity(0.06), radius: 10)
    }
}

struct RecentActivityCard: View {

    let icon: String
    let iconColor: Color
    let title: String
    let time: String
    let amount: String
    let amountColor: Color

    var body: some View {

        HStack {

            Circle()
                .fill(iconColor)
                .frame(width: 38,height: 38)
                .overlay {

                    Image(systemName: icon)
                        .foregroundColor(.white)
                }

            VStack(alignment: .leading) {

                Text(title)
                    .font(.title3)

                Text(time)
                    .foregroundColor(.gray)
            }

            Spacer()

            Text(amount)
                .font(.title2.bold())
                .foregroundColor(amountColor)
        }
        .padding(20)
        .background(Color.white)
        .cornerRadius(22)
        .shadow(color: .black.opacity(0.05), radius: 10)
    }
}

struct CustomTabBar: View {

    var body: some View {

        HStack {

            tab(
                icon: "house.fill",
                title: "Home",
                color: .purple
            )

            Spacer()

            tab(
                icon: "chart.bar.fill",
                title: "Analytics",
                color: .gray
            )

            Spacer()

            tab(
                icon: "magnifyingglass",
                title: "Explore",
                color: .gray
            )

            Spacer()

            tab(
                icon: "person.fill",
                title: "Profile",
                color: .gray
            )
        }
        .padding(.horizontal,32)
        .padding(.top,)
        .padding(.bottom,5)
        //.padding(.vertical,14)
        .background(.white)
    }

    func tab(icon: String,
             title: String,
             color: Color) -> some View {

        VStack(spacing: 5) {

            Image(systemName: icon)
                .font(.title2)

            Text(title)
                .font(.caption)
        }
        .foregroundColor(color)
    }
}
#Preview {
    HomeView()
}
