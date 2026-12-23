; ============================================================================
; Function: sub_FFF3B1FD
; Address:  0xFFF3B1FD - 0xFFF3B24C (size=79 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF693D1 (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF6941B (sub_FFF691DF) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF6B22F (sub_FFF6B22F) [Code_Near_Call]
;   -> 0xFFF6B630 (sub_FFF6B630) [Code_Near_Call]
;   -> 0xFFF6B617 (sub_FFF6B617) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B1FD:
  ; XREF IN: 0xFFF86988(Data_Offset), 0xFFF869A0(Data_Offset)
  FFF3B1FD  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B203  5845              movu.b  [r4], r5
  FFF3B205  6105              cmp     #0, r5
  FFF3B207  1F                bne.s   loc_FFF3B20E  ; XREF OUT: 0xFFF3B20E:loc_FFF3B20E
  FFF3B208  05270003          bsr.a   sub_FFF6B22F  ; XREF OUT: 0xFFF6B22F:sub_FFF6B22F
  FFF3B20C  2E19              bra.b   loc_FFF3B225  ; XREF OUT: 0xFFF3B225:loc_FFF3B225
loc_FFF3B20E:
  ; XREF IN: 0xFFF3B207(Code_Near_Jump)
  FFF3B20E  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF3B214  5845              movu.b  [r4], r5
  FFF3B216  6135              cmp     #3, r5
  FFF3B218  14                beq.s   loc_FFF3B21C  ; XREF OUT: 0xFFF3B21C:loc_FFF3B21C
  FFF3B219  6145              cmp     #4, r5
  FFF3B21B  1A                bne.s   loc_FFF3B225  ; XREF OUT: 0xFFF3B225:loc_FFF3B225
loc_FFF3B21C:
  ; XREF IN: 0xFFF3B218(Code_Near_Jump)
  FFF3B21C  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF3B222  F84428            mov.b   #28h, [r4] ; '('
loc_FFF3B225:
  ; XREF IN: 0xFFF3B20C(Code_Near_Jump), 0xFFF3B21B(Code_Near_Jump), 0xFFF693D1(Code_Near_Call), 0xFFF6941B(Code_Near_Call)
  FFF3B225  050B0403          bsr.a   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF3B229  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B22F  D351              mov.w   r1, [r5]
  FFF3B231  05E60303          bsr.a   sub_FFF6B617  ; XREF OUT: 0xFFF6B617:sub_FFF6B617
  FFF3B235  6101              cmp     #0, r1
  FFF3B237  13                beq.s   loc_FFF3B23A  ; XREF OUT: 0xFFF3B23A:loc_FFF3B23A
  FFF3B238  6011              sub     #1, r1
loc_FFF3B23A:
  ; XREF IN: 0xFFF3B237(Code_Near_Jump)
  FFF3B23A  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B240  D341              mov.w   r1, [r4]
  FFF3B242  6611              mov.l   #1, r1
  FFF3B244  056906FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B248  049D41FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
