; ============================================================================
; Function: sub_FFF6D9C0
; Address:  0xFFF6D9C0 - 0xFFF6D9D8 (size=24 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF0C1E5 (sub_FFF0C1C0) [Code_Near_Jump]
;   <- 0xFFF0C300 (sub_FFF0C2E8) [Code_Near_Call]
;   <- 0xFFF0C3F1 (sub_FFF0C3B9) [Code_Near_Call]
;   <- 0xFFF0D7D0 (sub_FFF0D799) [Code_Near_Call]
;   <- 0xFFF0D86D (sub_FFF0D83B) [Code_Near_Call]
;   <- 0xFFF1CC6C (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF29199 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF6A658 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A748 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6DB3B (sub_FFF6DA93) [Code_Near_Call]
;   <- 0xFFF6DB6C (sub_FFF6DA93) [Code_Near_Call]
;   <- 0xFFF6DB87 (sub_FFF6DA93) [Code_Near_Call]
;   <- 0xFFF6DBC0 (sub_FFF6DA93) [Code_Near_Call]
; ============================================================================

sub_FFF6D9C0:
  ; XREF IN: 0xFFF0C1E5(Code_Near_Jump), 0xFFF0C300(Code_Near_Call), 0xFFF0C3F1(Code_Near_Call), 0xFFF0D7D0(Code_Near_Call), 0xFFF0D86D(Code_Near_Call), 0xFFF1CC6C(Code_Near_Call), 0xFFF29199(Code_Near_Call), 0xFFF6A658(Code_Near_Call), ... (+5)
  FFF6D9C0  5B11              movu.b  r1, r1
  FFF6D9C2  FB4247210100      mov.l   #byte_12147, r4  ; XREF OUT: 0x00012147:byte_12147
  FFF6D9C8  6101              cmp     #0, r1
  FFF6D9CA  15                beq.s   loc_FFF6D9CF  ; XREF OUT: 0xFFF6D9CF:loc_FFF6D9CF
  FFF6D9CB  F84402            mov.b   #2, [r4]
  FFF6D9CE  02                rts
loc_FFF6D9CF:
  ; XREF IN: 0xFFF6D9CA(Code_Near_Jump)
  FFF6D9CF  5845              movu.b  [r4], r5
  FFF6D9D1  6105              cmp     #0, r5
  FFF6D9D3  1C                bne.s   loc_FFF6D9D7  ; XREF OUT: 0xFFF6D9D7:loc_FFF6D9D7
  FFF6D9D4  F84401            mov.b   #1, [r4]
loc_FFF6D9D7:
  ; XREF IN: 0xFFF6D9D3(Code_Near_Jump)
  FFF6D9D7  02                rts
