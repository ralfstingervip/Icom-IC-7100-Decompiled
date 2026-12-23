; ============================================================================
; Function: sub_FFF00D4A
; Address:  0xFFF00D4A - 0xFFF00D96 (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF004F3 (sub_FFF004E6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00C2A (sub_FFF00C2A) [Code_Near_Call]
; ============================================================================

sub_FFF00D4A:
  ; XREF IN: 0xFFF004F3(Code_Near_Call)
  FFF00D4A  FB526917F0FF      mov.l   #unk_FFF01769, r5  ; XREF OUT: 0xFFF01769:unk_FFF01769
  FFF00D50  FB42A8350100      mov.l   #byte_135A8, r4  ; XREF OUT: 0x000135A8:byte_135A8
  FFF00D56  5853              movu.b  [r5], r3
  FFF00D58  F842250FF0FF      mov.l   #sub_FFF00F25, [r4]  ; XREF OUT: 0xFFF00F25:sub_FFF00F25
  FFF00D5E  FB22F9350100      mov.l   #byte_135F9, r2  ; XREF OUT: 0x000135F9:byte_135F9
  FFF00D64  FB12B8340100      mov.l   #byte_134B8, r1  ; XREF OUT: 0x000134B8:byte_134B8
  FFF00D6A  05C0FEFF          bsr.a   sub_FFF00C2A  ; XREF OUT: 0xFFF00C2A:sub_FFF00C2A
  FFF00D6E  FB526E17F0FF      mov.l   #unk_FFF0176E, r5  ; XREF OUT: 0xFFF0176E:unk_FFF0176E
  FFF00D74  5852              movu.b  [r5], r2
  FFF00D76  FB42EC350100      mov.l   #byte_135EC, r4  ; XREF OUT: 0x000135EC:byte_135EC
  FFF00D7C  6603              mov.l   #0, r3
  FFF00D7E  FB52DF350100      mov.l   #byte_135DF, r5  ; XREF OUT: 0x000135DF:byte_135DF
  FFF00D84  6611              mov.l   #1, r1
  FFF00D86  660F              mov.l   #0, r15
  FFF00D88  09                bra.s   loc_FFF00D91  ; XREF OUT: 0xFFF00D91:loc_FFF00D91
loc_FFF00D89:
  ; XREF IN: 0xFFF00D93(Code_Near_Jump)
  FFF00D89  FD2051            mov.b   r1, [r5+]
  FFF00D8C  FD204F            mov.b   r15, [r4+]
  FFF00D8F  6213              add     #1, r3
loc_FFF00D91:
  ; XREF IN: 0xFFF00D88(Code_Near_Jump)
  FFF00D91  4723              cmp     r2, r3
  FFF00D93  29F6              blt.b   loc_FFF00D89  ; XREF OUT: 0xFFF00D89:loc_FFF00D89
  FFF00D95  02                rts
