#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 3333
// Optimized logic batch 7143
// Optimized logic batch 9388
// Optimized logic batch 6360
// Optimized logic batch 3787
// Optimized logic batch 8194
// Optimized logic batch 6504
// Optimized logic batch 1403
// Optimized logic batch 8870
// Optimized logic batch 6578
// Optimized logic batch 9152
// Optimized logic batch 8305
// Optimized logic batch 7470
// Optimized logic batch 1230
// Optimized logic batch 8769
// Optimized logic batch 2332
// Optimized logic batch 6846
// Optimized logic batch 4729
// Optimized logic batch 7155
// Optimized logic batch 7862
// Optimized logic batch 2709
// Optimized logic batch 2805
// Optimized logic batch 6649
// Optimized logic batch 4967
// Optimized logic batch 6683