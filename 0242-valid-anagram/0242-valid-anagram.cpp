class Solution {
public:
    bool isAnagram(string s, string t) {
        vector<int>vec(26,0);
        int n=s.size();
        int n1=t.size();
        if(n!=n1){
            return false;
        }
        for(int i=0;i<n;i++){
            vec[s[i]-'a']++;
        }
        for(int i=0;i<t.size();i++){
            vec[t[i]-'a']--;
        }
        for(int i=0;i<26;i++){
            if(vec[i]>0){
                return false;
            }
        }
        
        return true;
    }
};