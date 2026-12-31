/**
 * Definition for a binary tree node.
 * struct TreeNode {
 *     int val;
 *     TreeNode *left;
 *     TreeNode *right;
 *     TreeNode() : val(0), left(nullptr), right(nullptr) {}
 *     TreeNode(int x) : val(x), left(nullptr), right(nullptr) {}
 *     TreeNode(int x, TreeNode *left, TreeNode *right) : val(x), left(left), right(right) {}
 * };
 */
class Solution {
public:
    int widthOfBinaryTree(TreeNode* root) {
        if(!root){
            return 0;
        }
        
        queue<pair<TreeNode*,long long>>q;
        q.push({root,0});
        long long ans=0;
        while(!q.empty()){
            int n=q.size();
            long long l=q.front().second;
            long long r=q.back().second;
            ans=max(ans,r-l+1);
            for(int i=0;i<n;i++){
                TreeNode* a=q.front().first;
                long long ind=q.front().second-l;
                q.pop();
                if(a->left){
                    q.push({a->left,2*ind+1});
                }
                if(a->right){
                    q.push({a->right,2*ind+2});
                }


            }

        }
        return ans;
    }
};