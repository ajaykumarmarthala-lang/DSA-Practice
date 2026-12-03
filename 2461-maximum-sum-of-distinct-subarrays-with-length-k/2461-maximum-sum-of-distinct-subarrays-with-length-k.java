class Solution {
    public long maximumSubarraySum(int[] nums, int k) {
        long sum=0;
        long max=0;
        int left=0;
        HashSet<Integer> set = new HashSet<>();
        for(int i=0;i<nums.length;i++){
            while(set.contains(nums[i])){
                sum=sum-nums[left];
                set.remove(nums[left]);
                left++;
            }
            set.add(nums[i]);
            sum=sum+nums[i];
            if(i-left+1>k){
                sum=sum-nums[left];
                set.remove(nums[left]);
                left++;
            }
            if(i-left+1==k){
                max=Math.max(sum,max);
            }
        }
        return max;
    }
}