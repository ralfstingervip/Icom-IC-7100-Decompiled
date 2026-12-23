; ============================================================================
; Function: sub_FFF204DA
; Address:  0xFFF204DA - 0xFFF20503 (size=41 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2050B (sub_FFF20503) [Code_Near_Call]
;   <- 0xFFF205C7 (sub_FFF205B8) [Code_Near_Call]
; ============================================================================

sub_FFF204DA:
  ; XREF IN: 0xFFF2050B(Code_Near_Call), 0xFFF205C7(Code_Near_Call)
  FFF204DA  5B11              movu.b  r1, r1
  FFF204DC  6111              cmp     #1, r1
  FFF204DE  17                beq.s   loc_FFF204E5  ; XREF OUT: 0xFFF204E5:loc_FFF204E5
  FFF204DF  6121              cmp     #2, r1
  FFF204E1  200E              beq.b   loc_FFF204EF  ; XREF OUT: 0xFFF204EF:loc_FFF204EF
  FFF204E3  2E15              bra.b   loc_FFF204F8  ; XREF OUT: 0xFFF204F8:loc_FFF204F8
loc_FFF204E5:
  ; XREF IN: 0xFFF204DE(Code_Near_Jump)
  FFF204E5  FB42E5D50000      mov.l   #byte_D5E5, r4  ; XREF OUT: 0x0000D5E5:byte_D5E5
  FFF204EB  5845              movu.b  [r4], r5
  FFF204ED  2E13              bra.b   loc_FFF20500  ; XREF OUT: 0xFFF20500:loc_FFF20500
loc_FFF204EF:
  ; XREF IN: 0xFFF204E1(Code_Near_Jump)
  FFF204EF  FB42E6D50000      mov.l   #byte_D5E6, r4  ; XREF OUT: 0x0000D5E6:byte_D5E6
  FFF204F5  5845              movu.b  [r4], r5
  FFF204F7  09                bra.s   loc_FFF20500  ; XREF OUT: 0xFFF20500:loc_FFF20500
loc_FFF204F8:
  ; XREF IN: 0xFFF204E3(Code_Near_Jump)
  FFF204F8  FB42E7D50000      mov.l   #byte_D5E7, r4  ; XREF OUT: 0x0000D5E7:byte_D5E7
  FFF204FE  5845              movu.b  [r4], r5
loc_FFF20500:
  ; XREF IN: 0xFFF204ED(Code_Near_Jump), 0xFFF204F7(Code_Near_Jump)
  FFF20500  EF51              mov.l   r5, r1
  FFF20502  02                rts
