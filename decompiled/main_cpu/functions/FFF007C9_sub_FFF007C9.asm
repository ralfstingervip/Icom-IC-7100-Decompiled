; ============================================================================
; Function: sub_FFF007C9
; Address:  0xFFF007C9 - 0xFFF00813 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF004E6 (sub_FFF004E6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00C2A (sub_FFF00C2A) [Code_Near_Call]
; ============================================================================

sub_FFF007C9:
  ; XREF IN: 0xFFF004E6(Code_Near_Call)
  FFF007C9  FB526917F0FF      mov.l   #unk_FFF01769, r5  ; XREF OUT: 0xFFF01769:unk_FFF01769
  FFF007CF  FB42A4350100      mov.l   #byte_135A4, r4  ; XREF OUT: 0x000135A4:byte_135A4
  FFF007D5  5853              movu.b  [r5], r3
  FFF007D7  F842B40DF0FF      mov.l   #sub_FFF00DB4, [r4]  ; XREF OUT: 0xFFF00DB4:sub_FFF00DB4
  FFF007DD  FB22D4350100      mov.l   #byte_135D4, r2  ; XREF OUT: 0x000135D4:byte_135D4
  FFF007E3  FB12B0340100      mov.l   #byte_134B0, r1  ; XREF OUT: 0x000134B0:byte_134B0
  FFF007E9  05410400          bsr.a   sub_FFF00C2A  ; XREF OUT: 0xFFF00C2A:sub_FFF00C2A
  FFF007ED  FB526D17F0FF      mov.l   #unk_FFF0176D, r5  ; XREF OUT: 0xFFF0176D:unk_FFF0176D
  FFF007F3  5852              movu.b  [r5], r2
  FFF007F5  FB42D3350100      mov.l   #byte_135D3, r4  ; XREF OUT: 0x000135D3:byte_135D3
  FFF007FB  6603              mov.l   #0, r3
  FFF007FD  FB5214360100      mov.l   #byte_13614, r5  ; XREF OUT: 0x00013614:byte_13614
  FFF00803  6601              mov.l   #0, r1
  FFF00805  09                bra.s   loc_FFF0080E  ; XREF OUT: 0xFFF0080E:loc_FFF0080E
loc_FFF00806:
  ; XREF IN: 0xFFF00810(Code_Near_Jump)
  FFF00806  FD2151            mov.w   r1, [r5+]
  FFF00809  FD2041            mov.b   r1, [r4+]
  FFF0080C  6213              add     #1, r3
loc_FFF0080E:
  ; XREF IN: 0xFFF00805(Code_Near_Jump)
  FFF0080E  4723              cmp     r2, r3
  FFF00810  29F6              blt.b   loc_FFF00806  ; XREF OUT: 0xFFF00806:loc_FFF00806
  FFF00812  02                rts
