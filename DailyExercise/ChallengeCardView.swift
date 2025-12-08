import SwiftUI

struct ChallengeCardView: View {
    let challenge: Challenge // 데이터 받기
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: challenge.imageName)
                    .font(.title)
                    .foregroundColor(.white)
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundColor(.white.opacity(0.7))
            }
            
            Text(challenge.title)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.white)
            
            Text(challenge.description)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.9))
                .lineLimit(2)
            
            Spacer()

NavigationLink(destination: Text("운동 시작! 화이팅! 🔥")) {
    
    Text("시작하기")
        .font(.caption)
        .fontWeight(.bold)
        .foregroundColor(Color.blue)
        .padding(.vertical, 8)
        .padding(.horizontal, 16)
        .background(Color.white)
        .cornerRadius(20)
}
.padding() 
} 
        .frame(width: 160, height: 200) 
        .background(
            LinearGradient(gradient: Gradient(colors: [Color.blue, Color.purple]), startPoint: .topLeading, endPoint: .bottomTrailing)
        ) 
        .cornerRadius(20) 
    }
}  