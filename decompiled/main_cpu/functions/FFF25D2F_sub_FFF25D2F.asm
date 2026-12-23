; ============================================================================
; Function: sub_FFF25D2F
; Address:  0xFFF25D2F - 0xFFF25D6C (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26628 (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

sub_FFF25D2F:
  ; XREF IN: 0xFFF26628(Code_Near_Call)
  FFF25D2F  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF25D35  B059              movu.b  1[r5], r1
  FFF25D37  64F1              and     #0Fh, r1
  FFF25D39  054087FE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF25D3D  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF25D43  5A45B105          movu.b  5B1h[r4], r5
  FFF25D47  6105              cmp     #0, r5
  FFF25D49  2122              bne.b   loc_FFF25D6B  ; XREF OUT: 0xFFF25D6B:loc_FFF25D6B
  FFF25D4B  6101              cmp     #0, r1
  FFF25D4D  200C              beq.b   loc_FFF25D59  ; XREF OUT: 0xFFF25D59:loc_FFF25D59
  FFF25D4F  6111              cmp     #1, r1
  FFF25D51  10                beq.s   loc_FFF25D59  ; XREF OUT: 0xFFF25D59:loc_FFF25D59
  FFF25D52  6121              cmp     #2, r1
  FFF25D54  15                beq.s   loc_FFF25D59  ; XREF OUT: 0xFFF25D59:loc_FFF25D59
  FFF25D55  6131              cmp     #3, r1
  FFF25D57  2114              bne.b   loc_FFF25D6B  ; XREF OUT: 0xFFF25D6B:loc_FFF25D6B
loc_FFF25D59:
  ; XREF IN: 0xFFF25D4D(Code_Near_Jump), 0xFFF25D51(Code_Near_Jump), 0xFFF25D54(Code_Near_Jump)
  FFF25D59  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF25D5F  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25D65  F441              btst    #1, [r4].b
  FFF25D67  FCF95231          bmgeu   #6, 31h[r5].b
loc_FFF25D6B:
  ; XREF IN: 0xFFF25D49(Code_Near_Jump), 0xFFF25D57(Code_Near_Jump)
  FFF25D6B  02                rts
