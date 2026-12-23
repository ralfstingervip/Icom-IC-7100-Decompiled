; ============================================================================
; Function: sub_FFF50F43
; Address:  0xFFF50F43 - 0xFFF50F74 (size=49 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF389F9 (sub_FFF389F3) [Code_Near_Call]
;   <- 0xFFF38A14 (sub_FFF38A0E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF58CD1 (sub_FFF58CD1) [Code_Near_Call]
;   -> 0xFFF51D49 (sub_FFF51D49) [Code_Near_Call]
;   -> 0xFFF51A56 (sub_FFF51A56) [Code_Near_Call]
; ============================================================================

sub_FFF50F43:
  ; XREF IN: 0xFFF389F9(Code_Near_Call), 0xFFF38A14(Code_Near_Call)
  FFF50F43  6E67              pushm   r6-r7
  FFF50F45  FB52C40C0000      mov.l   #byte_CC4, r5  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50F4B  5B17              movu.b  r1, r7
  FFF50F4D  5852              movu.b  [r5], r2
  FFF50F4F  EF71              mov.l   r7, r1
  FFF50F51  05807D00          bsr.a   sub_FFF58CD1  ; XREF OUT: 0xFFF58CD1:sub_FFF58CD1
  FFF50F55  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF50F5B  B94D              movu.w  0Ah[r4], r5
  FFF50F5D  EF16              mov.l   r1, r6
  FFF50F5F  75558E            cmp     #-72h, r5
  FFF50F62  1D                bne.s   loc_FFF50F67  ; XREF OUT: 0xFFF50F67:loc_FFF50F67
  FFF50F63  39E60D            bsr.w   sub_FFF51D49  ; XREF OUT: 0xFFF51D49:sub_FFF51D49
  FFF50F66  0C                bra.s   loc_FFF50F6A  ; XREF OUT: 0xFFF50F6A:loc_FFF50F6A
loc_FFF50F67:
  ; XREF IN: 0xFFF50F62(Code_Near_Jump)
  FFF50F67  39EF0A            bsr.w   sub_FFF51A56  ; XREF OUT: 0xFFF51A56:sub_FFF51A56
loc_FFF50F6A:
  ; XREF IN: 0xFFF50F66(Code_Near_Jump)
  FFF50F6A  6107              cmp     #0, r7
  FFF50F6C  1B                bne.s   loc_FFF50F6F  ; XREF OUT: 0xFFF50F6F:loc_FFF50F6F
  FFF50F6D  6606              mov.l   #0, r6
loc_FFF50F6F:
  ; XREF IN: 0xFFF50F6C(Code_Near_Jump)
  FFF50F6F  EF61              mov.l   r6, r1
  FFF50F71  3F6702            rtsd    #8, r6-r7
