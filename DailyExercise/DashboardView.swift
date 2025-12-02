import SwiftUI

struct DashboardView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    
                    // 상단 헤더 (동기부여)
                    HStack {
                        VStack(alignment: .leading) {
                            Text("안녕하세요, 유화님 👋")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            Text("오늘도 힘차게 달려볼까요?")
                                .font(.title2)
                                .fontWeight(.bold)
                        }
                        Spacer()
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .frame(width: 40, height: 40)
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal)
                    
                    // 섹션 1: AI 코칭 (가로 스크롤)
                    VStack(alignment: .leading) {
                        Text("오늘의 추천 챌린지")
                            .font(.title3)
                            .fontWeight(.bold)
                            .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                // 3가지 옵션 반복해서 보여주기
                                ForEach(sampleChallenges) { challenge in
                                    ChallengeCardView(challenge: challenge)
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    // 섹션 2: 데이터 시각화
                    VStack(alignment: .leading) {
                        Text("나의 활동")
                            .font(.title3)
                            .fontWeight(.bold)
                            .padding(.horizontal)
                        
                        // 여기에 WeeklyChartView 연결
                        WeeklyChartView()
                            .frame(height: 250)
                            .padding(.horizontal)
                    }
                    
                    Spacer()
                }
                .padding(.vertical)
            }
            .background(Color(uiColor: .systemGroupedBackground)) // 배경색
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    DashboardView()
}
