; ============================================================================
; Function: sub_FFF01F6E
; Address:  0xFFF01F6E - 0xFFF01F95 (size=39 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1384A (sub_FFF13837) [Code_Near_Call]
;   <- 0xFFF1387A (sub_FFF13837) [Code_Near_Call]
;   <- 0xFFF13889 (sub_FFF13887) [Code_Near_Call]
; ============================================================================

sub_FFF01F6E:
  ; XREF IN: 0xFFF1384A(Code_Near_Call), 0xFFF1387A(Code_Near_Call), 0xFFF13889(Code_Near_Call)
  FFF01F6E  6E23              pushm   r2-r3
  FFF01F70  FB2E28C008        mov.l   #byte_8C028, r2  ; XREF OUT: 0x0008C028:byte_8C028
  FFF01F75  5823              movu.b  [r2], r3
loc_FFF01F77:
  ; XREF IN: 0xFFF01F90(Code_Near_Jump)
  FFF01F77  7A03              bclr    #0, r3
  FFF01F79  C323              mov.b   r3, [r2]
  FFF01F7B  03                nop
  FFF01F7C  03                nop
  FFF01F7D  03                nop
  FFF01F7E  03                nop
  FFF01F7F  03                nop
  FFF01F80  03                nop
  FFF01F81  03                nop
  FFF01F82  03                nop
  FFF01F83  03                nop
  FFF01F84  6011              sub     #1, r1
  FFF01F86  7803              bset    #0, r3
  FFF01F88  C323              mov.b   r3, [r2]
  FFF01F8A  03                nop
  FFF01F8B  03                nop
  FFF01F8C  03                nop
  FFF01F8D  03                nop
  FFF01F8E  03                nop
  FFF01F8F  03                nop
  FFF01F90  21E7              bne.b   loc_FFF01F77  ; XREF OUT: 0xFFF01F77:loc_FFF01F77
  FFF01F92  6F23              popm    r2-r3
  FFF01F94  02                rts
