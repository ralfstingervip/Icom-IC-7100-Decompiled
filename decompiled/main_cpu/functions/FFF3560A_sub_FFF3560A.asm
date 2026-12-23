; ============================================================================
; Function: sub_FFF3560A
; Address:  0xFFF3560A - 0xFFF3563C (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35828 (sub_FFF357DF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF356A7 (sub_FFF356A7) [Code_Near_Call]
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Jump]
; ============================================================================

sub_FFF3560A:
  ; XREF IN: 0xFFF35828(Code_Near_Call), 0xFFF85E58(Data_Offset)
  FFF3560A  7EA6              push.l  r6
  FFF3560C  FB32E8D50000      mov.l   #byte_D5E8, r3  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF35612  5835              movu.b  [r3], r5
  FFF35614  FB42DF73F8FF      mov.l   #unk_FFF873DF, r4  ; XREF OUT: 0xFFF873DF:unk_FFF873DF
  FFF3561A  6C45              shll    #4, r5
  FFF3561C  FEC545            movu.b  [r5, r4], r5
  FFF3561F  FB62B9D40000      mov.l   #byte_D4B9, r6  ; XREF OUT: 0x0000D4B9:byte_D4B9
  FFF35625  6C25              shll    #2, r5
  FFF35627  4B56              add     r5, r6
  FFF35629  397E00            bsr.w   sub_FFF356A7  ; XREF OUT: 0xFFF356A7:sub_FFF356A7
  FFF3562C  FB327CCAF8FF      mov.l   #unk_FFF8CA7C, r3  ; XREF OUT: 0xFFF8CA7C:unk_FFF8CA7C
  FFF35632  6624              mov.l   #2, r4
  FFF35634  EF62              mov.l   r6, r2
  FFF35636  7EB6              pop     r6
  FFF35638  046255FE          bra.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
