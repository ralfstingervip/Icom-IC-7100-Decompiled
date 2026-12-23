; ============================================================================
; Function: sub_FFF50B97
; Address:  0xFFF50B97 - 0xFFF50BAB (size=20 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF50BCE (sub_FFF50BAB) [Code_Near_Call]
;   <- 0xFFF50CCB (sub_FFF50CA6) [Code_Near_Call]
;   <- 0xFFF50ECF (sub_FFF50E1C) [Code_Near_Call]
;   <- 0xFFF50F06 (sub_FFF50ED5) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFF4F869 (sub_FFF4F869) [Code_Near_Call]
;   -> 0xFFF4F883 (sub_FFF4F883) [Code_Near_Call]
;   -> 0xFFF4F89D (sub_FFF4F89D) [Code_Near_Call]
;   -> 0xFFF4F8EB (sub_FFF4F8EB) [Code_Near_Call]
;   -> 0xFFF4F916 (sub_FFF4F916) [Code_Near_Jump]
; ============================================================================

sub_FFF50B97:
  ; XREF IN: 0xFFF50BCE(Code_Near_Call), 0xFFF50CCB(Code_Near_Call), 0xFFF50ECF(Code_Near_Call), 0xFFF50F06(Code_Near_Jump)
  FFF50B97  05D2ECFF          bsr.a   sub_FFF4F869  ; XREF OUT: 0xFFF4F869:sub_FFF4F869
  FFF50B9B  05E8ECFF          bsr.a   sub_FFF4F883  ; XREF OUT: 0xFFF4F883:sub_FFF4F883
  FFF50B9F  05FEECFF          bsr.a   sub_FFF4F89D  ; XREF OUT: 0xFFF4F89D:sub_FFF4F89D
  FFF50BA3  0548EDFF          bsr.a   sub_FFF4F8EB  ; XREF OUT: 0xFFF4F8EB:sub_FFF4F8EB
  FFF50BA7  046FEDFF          bra.a   sub_FFF4F916  ; XREF OUT: 0xFFF4F916:sub_FFF4F916
