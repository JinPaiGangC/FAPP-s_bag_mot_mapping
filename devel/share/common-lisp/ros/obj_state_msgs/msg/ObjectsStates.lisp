; Auto-generated. Do not edit!


(cl:in-package obj_state_msgs-msg)


;//! \htmlinclude ObjectsStates.msg.html

(cl:defclass <ObjectsStates> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (states
    :reader states
    :initarg :states
    :type (cl:vector obj_state_msgs-msg:State)
   :initform (cl:make-array 0 :element-type 'obj_state_msgs-msg:State :initial-element (cl:make-instance 'obj_state_msgs-msg:State))))
)

(cl:defclass ObjectsStates (<ObjectsStates>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ObjectsStates>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ObjectsStates)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name obj_state_msgs-msg:<ObjectsStates> is deprecated: use obj_state_msgs-msg:ObjectsStates instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <ObjectsStates>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader obj_state_msgs-msg:header-val is deprecated.  Use obj_state_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'states-val :lambda-list '(m))
(cl:defmethod states-val ((m <ObjectsStates>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader obj_state_msgs-msg:states-val is deprecated.  Use obj_state_msgs-msg:states instead.")
  (states m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ObjectsStates>) ostream)
  "Serializes a message object of type '<ObjectsStates>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'states))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'states))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ObjectsStates>) istream)
  "Deserializes a message object of type '<ObjectsStates>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'states) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'states)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'obj_state_msgs-msg:State))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ObjectsStates>)))
  "Returns string type for a message object of type '<ObjectsStates>"
  "obj_state_msgs/ObjectsStates")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ObjectsStates)))
  "Returns string type for a message object of type 'ObjectsStates"
  "obj_state_msgs/ObjectsStates")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ObjectsStates>)))
  "Returns md5sum for a message object of type '<ObjectsStates>"
  "b34e98b44f3d41b2bb7657f79bef25bb")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ObjectsStates)))
  "Returns md5sum for a message object of type 'ObjectsStates"
  "b34e98b44f3d41b2bb7657f79bef25bb")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ObjectsStates>)))
  "Returns full string definition for message of type '<ObjectsStates>"
  (cl:format cl:nil "Header header~%State[] states~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: obj_state_msgs/State~%Header header~%geometry_msgs/Vector3 size~%geometry_msgs/Vector3 position~%geometry_msgs/Vector3 velocity~%geometry_msgs/Vector3 acceleration~%geometry_msgs/Vector3 poscov~%================================================================================~%MSG: geometry_msgs/Vector3~%# This represents a vector in free space. ~%# It is only meant to represent a direction. Therefore, it does not~%# make sense to apply a translation to it (e.g., when applying a ~%# generic rigid transformation to a Vector3, tf2 will only apply the~%# rotation). If you want your data to be translatable too, use the~%# geometry_msgs/Point message instead.~%~%float64 x~%float64 y~%float64 z~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ObjectsStates)))
  "Returns full string definition for message of type 'ObjectsStates"
  (cl:format cl:nil "Header header~%State[] states~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: obj_state_msgs/State~%Header header~%geometry_msgs/Vector3 size~%geometry_msgs/Vector3 position~%geometry_msgs/Vector3 velocity~%geometry_msgs/Vector3 acceleration~%geometry_msgs/Vector3 poscov~%================================================================================~%MSG: geometry_msgs/Vector3~%# This represents a vector in free space. ~%# It is only meant to represent a direction. Therefore, it does not~%# make sense to apply a translation to it (e.g., when applying a ~%# generic rigid transformation to a Vector3, tf2 will only apply the~%# rotation). If you want your data to be translatable too, use the~%# geometry_msgs/Point message instead.~%~%float64 x~%float64 y~%float64 z~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ObjectsStates>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'states) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ObjectsStates>))
  "Converts a ROS message object to a list"
  (cl:list 'ObjectsStates
    (cl:cons ':header (header msg))
    (cl:cons ':states (states msg))
))
