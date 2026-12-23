; ============================================================================
; Function: sub_FFF58C34
; Address:  0xFFF58C34 - 0xFFF58C53 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF506C5 (sub_FFF506C5) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF58AF2 (sub_FFF58AF2) [Code_Near_Call]
;   -> 0xFFF585DE (sub_FFF585DE) [Code_Near_Call]
; ============================================================================

sub_FFF58C34:
  ; XREF IN: 0xFFF506C5(Code_Near_Call)
  FFF58C34  39BEFE            bsr.w   sub_FFF58AF2  ; XREF OUT: 0xFFF58AF2:sub_FFF58AF2
  FFF58C37  FB226E430000      mov.l   #byte_436E, r2  ; XREF OUT: 0x0000436E:byte_436E
  FFF58C3D  FB12764A0000      mov.l   #byte_4A76, r1  ; XREF OUT: 0x00004A76:byte_4A76
  FFF58C43  059BF9FF          bsr.a   sub_FFF585DE  ; XREF OUT: 0xFFF585DE:sub_FFF585DE
  FFF58C47  FB422BF70000      mov.l   #byte_F72B, r4  ; XREF OUT: 0x0000F72B:byte_F72B
  FFF58C4D  F84500            mov.w   #0, [r4]
  FFF58C50  6611              mov.l   #1, r1
  FFF58C52  02                rts
