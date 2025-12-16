
(cl:in-package :asdf)

(defsystem "obj_state_msgs-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :geometry_msgs-msg
               :std_msgs-msg
)
  :components ((:file "_package")
    (:file "ObjectsStates" :depends-on ("_package_ObjectsStates"))
    (:file "_package_ObjectsStates" :depends-on ("_package"))
    (:file "State" :depends-on ("_package_State"))
    (:file "_package_State" :depends-on ("_package"))
  ))