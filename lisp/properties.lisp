(defun putprop (sym val prop)
  (setf (get sym prop) val))

(putprop 'john 'male 'gender)
(putprop 'john 25 'age)

(print (get 'john 'gender))
(print (get 'john 'age))
