; ============================================================================
; Function: sub_FFF3A888
; Address:  0xFFF3A888 - 0xFFF3A8AC (size=36 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3A0AC (sub_FFF39FB2) [Code_Near_Call]
;   <- 0xFFF3A31B (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A3AD (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A49F (sub_FFF3A24B) [Code_Near_Call]
; ============================================================================

sub_FFF3A888:
  ; XREF IN: 0xFFF3A0AC(Code_Near_Call), 0xFFF3A31B(Code_Near_Call), 0xFFF3A3AD(Code_Near_Call), 0xFFF3A49F(Code_Near_Call)
  FFF3A888  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF3A88E  5845              movu.b  [r4], r5
  FFF3A890  6601              mov.l   #0, r1
  FFF3A892  6105              cmp     #0, r5
  FFF3A894  200F              beq.b   loc_FFF3A8A3  ; XREF OUT: 0xFFF3A8A3:loc_FFF3A8A3
  FFF3A896  FB3288080000      mov.l   #byte_888, r3  ; XREF OUT: 0x00000888:byte_888
  FFF3A89C  B234              movu.b  8[r3], r4
  FFF3A89E  6104              cmp     #0, r4
  FFF3A8A0  1B                bne.s   loc_FFF3A8A3  ; XREF OUT: 0xFFF3A8A3:loc_FFF3A8A3
  FFF3A8A1  6611              mov.l   #1, r1
loc_FFF3A8A3:
  ; XREF IN: 0xFFF3A894(Code_Near_Jump), 0xFFF3A8A0(Code_Near_Jump)
  FFF3A8A3  FB3288080000      mov.l   #byte_888, r3  ; XREF OUT: 0x00000888:byte_888
  FFF3A8A9  8235              mov.b   r5, 8[r3]
  FFF3A8AB  02                rts
