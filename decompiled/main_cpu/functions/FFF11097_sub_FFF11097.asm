; ============================================================================
; Function: sub_FFF11097
; Address:  0xFFF11097 - 0xFFF110E6 (size=79 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0BDBF (sub_FFF0BDAD) [Code_Near_Jump]
;   <- 0xFFF21AAB (sub_FFF21A70) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Jump]
; ============================================================================

sub_FFF11097:
  ; XREF IN: 0xFFF0BDBF(Code_Near_Jump), 0xFFF21AAB(Code_Near_Call)
  FFF11097  FB5210040000      mov.l   #byte_410, r5  ; XREF OUT: 0x00000410:byte_410
  FFF1109D  5852              movu.b  [r5], r2
  FFF1109F  6102              cmp     #0, r2
  FFF110A1  2044              beq.b   loc_FFF110E5  ; XREF OUT: 0xFFF110E5:loc_FFF110E5
  FFF110A3  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF110A9  5B14              movu.b  r1, r4
  FFF110AB  F456              btst    #6, [r5].b
  FFF110AD  FCDB52            scgeu.l r5
  FFF110B0  6104              cmp     #0, r4
  FFF110B2  17                beq.s   loc_FFF110B9  ; XREF OUT: 0xFFF110B9:loc_FFF110B9
  FFF110B3  6114              cmp     #1, r4
  FFF110B5  201A              beq.b   loc_FFF110CF  ; XREF OUT: 0xFFF110CF:loc_FFF110CF
  FFF110B7  2E2E              bra.b   loc_FFF110E5  ; XREF OUT: 0xFFF110E5:loc_FFF110E5
loc_FFF110B9:
  ; XREF IN: 0xFFF110B2(Code_Near_Jump)
  FFF110B9  FB42DCDEF7FF      mov.l   #unk_FFF7DEDC, r4  ; XREF OUT: 0xFFF7DEDC:unk_FFF7DEDC
  FFF110BF  6C42              shll    #4, r2
  FFF110C1  4B24              add     r2, r4
  FFF110C3  5845              movu.b  [r4], r5
  FFF110C5  6865              shlr    #6, r5
  FFF110C7  5B55              movu.b  r5, r5
  FFF110C9  6125              cmp     #2, r5
  FFF110CB  2817              bge.b   loc_FFF110E2  ; XREF OUT: 0xFFF110E2:loc_FFF110E2
  FFF110CD  2E18              bra.b   loc_FFF110E5  ; XREF OUT: 0xFFF110E5:loc_FFF110E5
loc_FFF110CF:
  ; XREF IN: 0xFFF110B5(Code_Near_Jump)
  FFF110CF  6105              cmp     #0, r5
  FFF110D1  2014              beq.b   loc_FFF110E5  ; XREF OUT: 0xFFF110E5:loc_FFF110E5
  FFF110D3  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF110D9  B94D              movu.w  0Ah[r4], r5
  FFF110DB  755583            cmp     #-7Dh, r5
  FFF110DE  1F                bne.s   loc_FFF110E5  ; XREF OUT: 0xFFF110E5:loc_FFF110E5
  FFF110DF  6112              cmp     #1, r2
  FFF110E1  1C                bne.s   loc_FFF110E5  ; XREF OUT: 0xFFF110E5:loc_FFF110E5
loc_FFF110E2:
  ; XREF IN: 0xFFF110CB(Code_Near_Jump)
  FFF110E2  386CFF            bra.w   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
loc_FFF110E5:
  ; XREF IN: 0xFFF110A1(Code_Near_Jump), 0xFFF110B7(Code_Near_Jump), 0xFFF110CD(Code_Near_Jump), 0xFFF110D1(Code_Near_Jump), 0xFFF110DE(Code_Near_Jump), 0xFFF110E1(Code_Near_Jump)
  FFF110E5  02                rts
