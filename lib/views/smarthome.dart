import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:six_container_switch/controller/smartHome-controller.dart';
import 'package:six_container_switch/utilittes/compnents/smart-things-widgets.dart';

class SmartHomeApp extends StatelessWidget {

   SmartHomeApp({super.key});


  @override
  Widget build(BuildContext context) {
    SmartHome smartHome=Get.put(SmartHome());
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Column(
        children: [
          SizedBox(height: 100,),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Obx(()=>SmartThings(
                  color: smartHome.isLampOn.value==false?Colors.black:Colors.white,
                  child: Icon(smartHome.isLampOn.value==false?Icons.lightbulb_outline_sharp:Icons.light_mode_outlined,
                    color: smartHome.isLampOn.value==false?Colors.grey:Colors.yellow,size: 50,))),




              Obx(()=> SmartThings(
                  color: smartHome.isFridge.value==false?Colors.grey:Colors.lightBlue,
                  child: Icon(smartHome.isFridge.value==false?Icons.offline_bolt_outlined:Icons.offline_bolt_outlined,size: 50,
                  color: smartHome.isFridge.value==false?Colors.white:Colors.red,))),



             Obx(()=> SmartThings(
                 color: smartHome.isTourch.value==false?Colors.black:Colors.white,
                 child: Icon(smartHome.isTourch.value==false?Icons.flashlight_off_outlined:Icons.flashlight_on,
                   color: smartHome.isTourch.value==false?Colors.grey:Colors.yellow,size: 50,))),

            ],
          ),
          SizedBox(height: 20,),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Obx(()=>SmartThings(
                  color: Colors.blueGrey,
                  child: Icon(smartHome.isVolume.value==false?Icons.volume_mute_sharp:Icons.volume_up,size: 50,
                  color: smartHome.isVolume.value==false?Colors.red:Colors.white,))),

              Obx(()=>
              SmartThings(
                  color:Colors.white,
                  child: Icon(smartHome.isLock.value==false?Icons.lock_outline:Icons.lock_open,size: 50,
                  color: smartHome.isLock.value==false?Colors.red:Colors.lightGreen,))),


              Obx(()=>
                SmartThings(
                    color:Colors.brown.shade300,
                    // smartHome.isTv.value==false?Colors.white:Colors.blue.shade100,
                    child: Icon(smartHome.isTv.value==false?Icons.tv_off:Icons.tv,size: 50,
                    color: smartHome.isTv.value==false?Colors.black:Colors.yellow,)),)

            ],
          ),



          SizedBox(height: 100,),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              Obx(()=> Container(
                height: 150,
                width: 120,
                decoration: BoxDecoration(
                  color: smartHome.isLampOn.value==false?Colors.grey:Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 10,),
                    Text('Lamp',style: TextStyle(fontWeight: FontWeight.bold),),
                    SizedBox(height: 40,),
                    Text(smartHome.isLampOn.value==false?'Off':'On'),



                    Switch(

                        activeColor: Colors.white,
                        activeTrackColor: Colors.green,
                        value: smartHome.isLampOn.value, onChanged: (value){
                      smartHome.isLampOn.value=value;

                    })
                  ],
                ),
              ),),



              Obx(()=>Container(
                height: 150,
                width: 120,
                decoration: BoxDecoration(
                  color: smartHome.isFridge.value==false?Colors.grey:Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 10,),
                    Text('Fridge',style: TextStyle(fontWeight: FontWeight.bold),),
                    SizedBox(height: 40,),
                    Text(smartHome.isFridge.value==false?'Off':'On'),



                    Switch(

                        activeColor: Colors.white,
                        activeTrackColor: Colors.green,
                        value: smartHome.isFridge.value, onChanged: (value){
                      smartHome.isFridge.value=value;

                    })
                  ],
                ),
              ),),


              Obx(()=>Container(
                height: 150,
                width: 120,
                decoration: BoxDecoration(
                  color: smartHome.isTourch.value==false?Colors.grey:Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 10,),
                    Text('Tourch',style: TextStyle(fontWeight: FontWeight.bold),),
                    SizedBox(height: 40,),
                    Text(smartHome.isTourch.value==false?'Off':'On'),



                    Switch(

                        activeColor: Colors.white,
                        activeTrackColor: Colors.green,
                        value: smartHome.isTourch.value, onChanged: (value){
                      smartHome.isTourch.value=value;

                    })
                  ],
                ),
              ),)


            ],
          ),




          ///todo:- 2nd row

          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              Obx(()=>Container(
                height: 150,
                width: 120,
                decoration: BoxDecoration(
                  color: smartHome.isVolume.value==false?Colors.grey:Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 10,),
                    Text('Volume',style: TextStyle(fontWeight: FontWeight.bold),),
                    SizedBox(height: 40,),
                    Text(smartHome.isVolume.value==false?'Mute':'Volume up'),



                    Switch(

                        activeColor: Colors.white,
                        activeTrackColor: Colors.green,
                        value: smartHome.isVolume.value, onChanged: (value){
                      smartHome.isVolume.value=value;

                    })
                  ],
                ),
              ),),



              Obx(()=> Container(
                height: 150,
                width: 120,
                decoration: BoxDecoration(
                  color: smartHome.isLock.value==false?Colors.grey:Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 10,),
                    Text('Lock',style: TextStyle(fontWeight: FontWeight.bold),),
                    SizedBox(height: 40,),
                    Text(smartHome.isLock.value==false?'Locked':'Unlock'),



                    Switch(

                        activeColor: Colors.white,
                        activeTrackColor: Colors.green,
                        value: smartHome.isLock.value, onChanged: (value){
                      smartHome.isLock.value=value;

                    })
                  ],
                ),
              ),),


      Obx(()=>Container(
                height: 150,
                width: 120,
                decoration: BoxDecoration(
                  color: smartHome.isTv.value==false?Colors.grey:Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 10,),
                    Text('Tv',style: TextStyle(fontWeight: FontWeight.bold),),
                    SizedBox(height: 40,),
                    Text(smartHome.isTv.value==false?'Off':'On'),



                    Switch(

                        activeColor: Colors.white,
                        activeTrackColor: Colors.green,
                        value: smartHome.isTv.value, onChanged: (value){
                      smartHome.isTv.value=value;

                    })
                  ],
                ),
              ),)


            ],
          ),















        ],
      ),
    );
  }
}
