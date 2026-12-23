; ============================================================================
; Function: sub_FFF521EF
; Address:  0xFFF521EF - 0xFFF52222 (size=51 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF509DE (sub_FFF509DE) [Code_Near_Call]
;   <- 0xFFF512B8 (sub_FFF512AF) [Code_Near_Call]
;   <- 0xFFF51E2B (sub_FFF51DE2) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF58FDE (sub_FFF58FDE) [Code_Near_Call]
;   -> 0xFFF50945 (sub_FFF50945) [Code_Near_Call]
;   -> 0xFFF512D3 (sub_FFF512D3) [Code_Near_Call]
; ============================================================================

sub_FFF521EF:
  ; XREF IN: 0xFFF509DE(Code_Near_Call), 0xFFF512B8(Code_Near_Call), 0xFFF51E2B(Code_Near_Call)
  FFF521EF  7EA6              push.l  r6
  FFF521F1  FB62C40C0000      mov.l   #byte_CC4, r6  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF521F7  B86A              movu.w  2[r6], r2
  FFF521F9  FB12700D0000      mov.l   #byte_D70, r1  ; XREF OUT: 0x00000D70:byte_D70
  FFF521FF  06C96202          add     4[r6].uw, r2
  FFF52203  5F22              movu.w  r2, r2
  FFF52205  05D96D00          bsr.a   sub_FFF58FDE  ; XREF OUT: 0xFFF58FDE:sub_FFF58FDE
  FFF52209  5862              movu.b  [r6], r2
  FFF5220B  FB12040D0000      mov.l   #byte_D04, r1  ; XREF OUT: 0x00000D04:byte_D04
  FFF52211  3934E7            bsr.w   sub_FFF50945  ; XREF OUT: 0xFFF50945:sub_FFF50945
  FFF52214  6611              mov.l   #1, r1
  FFF52216  39BDF0            bsr.w   sub_FFF512D3  ; XREF OUT: 0xFFF512D3:sub_FFF512D3
  FFF52219  6111              cmp     #1, r1
  FFF5221B  FCD161EB          scne.b  0EBh[r6]
  FFF5221F  3F6601            rtsd    #4, r6-r6
