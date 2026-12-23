; ============================================================================
; Function: sub_FFF13E1D
; Address:  0xFFF13E1D - 0xFFF13E5E (size=65 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40413 (isr_vec_111) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF13AB3 (sub_FFF13AB3) [Code_Near_Call]
;   -> 0xFFF13C0B (sub_FFF13C0B) [Code_Near_Call]
; ============================================================================

sub_FFF13E1D:
  ; XREF IN: 0xFFF40413(Code_Near_Call)
  FFF13E1D  7EA6              push.l  r6
  FFF13E1F  FB42938D0000      mov.l   #byte_8D93, r4  ; XREF OUT: 0x00008D93:byte_8D93
  FFF13E25  5845              movu.b  [r4], r5
  FFF13E27  6105              cmp     #0, r5
  FFF13E29  2032              beq.b   loc_FFF13E5B  ; XREF OUT: 0xFFF13E5B:loc_FFF13E5B
  FFF13E2B  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF13E31  5845              movu.b  [r4], r5
  FFF13E33  6105              cmp     #0, r5
  FFF13E35  2126              bne.b   loc_FFF13E5B  ; XREF OUT: 0xFFF13E5B:loc_FFF13E5B
  FFF13E37  FB5E48C008        mov.l   #byte_8C048, r5  ; XREF OUT: 0x0008C048:byte_8C048
  FFF13E3C  F456              btst    #6, [r5].b
  FFF13E3E  FCDB52            scgeu.l r5
  FFF13E41  FB32948D0000      mov.l   #byte_8D94, r3  ; XREF OUT: 0x00008D94:byte_8D94
  FFF13E47  EF56              mov.l   r5, r6
  FFF13E49  4435              cmp     [r3], r5
  FFF13E4B  2010              beq.b   loc_FFF13E5B  ; XREF OUT: 0xFFF13E5B:loc_FFF13E5B
  FFF13E4D  3966FC            bsr.w   sub_FFF13AB3  ; XREF OUT: 0xFFF13AB3:sub_FFF13AB3
  FFF13E50  39BBFD            bsr.w   sub_FFF13C0B  ; XREF OUT: 0xFFF13C0B:sub_FFF13C0B
  FFF13E53  FB32948D0000      mov.l   #byte_8D94, r3  ; XREF OUT: 0x00008D94:byte_8D94
  FFF13E59  C336              mov.b   r6, [r3]
loc_FFF13E5B:
  ; XREF IN: 0xFFF13E29(Code_Near_Jump), 0xFFF13E35(Code_Near_Jump), 0xFFF13E4B(Code_Near_Jump)
  FFF13E5B  3F6601            rtsd    #4, r6-r6
