# Learnings

-> Use sealed classes for bloc events and states, final class for bloc
-> Singleton pattern is cool for loggers and stuff, but not for api client, for that better use dependency injection as we'd need testability and single point of injection (IoC means my class doesn’t create dependencies—it receives them)

-> Either<Faiulre, Success> : left() gives the error and right() gives the success!

-> Datasource method throw execeptoins or model, the repo impl at data layer handles the conversion of model to entity, and wrapping the results in the Either<E, T>. The use case calls the repo methods,
the bloc uses the Either via using the .fold() on the result of the use_case();


-> RxDart comes in handy when you'd need to apply in stuff like debounce in 

-> Rx.defer() delays creating a stream until someone subscribes—and recreates it on every retry/subscription. Without defer, if the stream dies, its retried in the same connection rather than creating a new one

-> Exponential backoff!, we've seen things retrying with increase in duration, like retrying in 5s, retrying in 10s, retrying in 30s and so on till a certain number of times, this prevents the overload on the server and is referred to as exponential backoff