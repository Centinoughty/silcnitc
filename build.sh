# build the image
docker build -t silcnitc .

# run the container
docker run -v $PWD/workdir:/home/expl/xsm_expl/workdir -d --name expl -i silcnitc

