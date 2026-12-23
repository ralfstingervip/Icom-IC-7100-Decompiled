; ============================================================================
; Function: sub_FFF1D825
; Address:  0xFFF1D825 - 0xFFF1D874 (size=79 bytes, chunks=1)
; Callers (86):
;   <- 0xFFF1E30B (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E314 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E356 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E433 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E447 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E46A (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E473 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E492 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E4A2 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E4C9 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E4E1 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E504 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E51A (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E52A (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E53D (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E56F (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E580 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E591 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E5A2 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E5BC (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E5D4 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E603 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E61B (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E633 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E64C (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E666 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E677 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E688 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E6B2 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E6CA (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E6F9 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E711 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E727 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E740 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E754 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E783 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E79D (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E7A6 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E7B5 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E7C7 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E7D7 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E7F8 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E801 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E810 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E822 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E837 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E847 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E85F (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E868 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E878 (sub_FFF1E125) [Code_Near_Call]
;   ... (36 more callers)
; ============================================================================

sub_FFF1D825:
  ; XREF IN: 0xFFF1EBA8(Code_Near_Call)
  FFF1D825  FB3208F2F7FF      mov.l   #unk_FFF7F208, r3  ; XREF OUT: 0xFFF7F208:unk_FFF7F208
  FFF1D82B  FB4A1801          mov.l   #118h, r4
  FFF1D82F  5F11              movu.w  r1, r1
loc_FFF1D831:
  ; XREF IN: 0xFFF1D83E(Code_Near_Jump)
  FFF1D831  06C431            cmp     [r3].uw, r1
  FFF1D834  200C              beq.b   loc_FFF1D840  ; XREF OUT: 0xFFF1D840:loc_FFF1D840
  FFF1D836  6014              sub     #1, r4
  FFF1D838  5F44              movu.w  r4, r4
  FFF1D83A  6283              add     #8, r3
  FFF1D83C  6104              cmp     #0, r4
  FFF1D83E  21F3              bne.b   loc_FFF1D831  ; XREF OUT: 0xFFF1D831:loc_FFF1D831
loc_FFF1D840:
  ; XREF IN: 0xFFF1D834(Code_Near_Jump)
  FFF1D840  FB520BEDF1FF      mov.l   #sub_FFF1ED0B, r5  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1D846  6104              cmp     #0, r4
  FFF1D848  13                beq.s   loc_FFF1D84B  ; XREF OUT: 0xFFF1D84B:loc_FFF1D84B
  FFF1D849  A83D              mov.l   4[r3], r5
loc_FFF1D84B:
  ; XREF IN: 0xFFF1D848(Code_Near_Jump)
  FFF1D84B  7F05              jmp     r5
loc_FFF1D84D:
  ; XREF IN: 0xFFF1E30B(Code_Near_Call), 0xFFF1E314(Code_Near_Call), 0xFFF1E356(Code_Near_Call), 0xFFF1E433(Code_Near_Call), 0xFFF1E447(Code_Near_Call), 0xFFF1E46A(Code_Near_Call), 0xFFF1E473(Code_Near_Call), 0xFFF1E492(Code_Near_Call), ... (+77)
  FFF1D84D  FB3218340000      mov.l   #byte_3418, r3  ; XREF OUT: 0x00003418:byte_3418
  FFF1D853  5C34              movu.w  [r3], r4
  FFF1D855  6104              cmp     #0, r4
  FFF1D857  201C              beq.b   loc_FFF1D873  ; XREF OUT: 0xFFF1D873:loc_FFF1D873
loc_FFF1D859:
  ; XREF IN: 0xFFF1D86D(Code_Near_Jump)
  FFF1D859  5C15              movu.w  [r1], r5
  FFF1D85B  7705FFFF00        cmp     #0FFFFh, r5
  FFF1D860  2013              beq.b   loc_FFF1D873  ; XREF OUT: 0xFFF1D873:loc_FFF1D873
  FFF1D862  7705FEFF00        cmp     #0FFFEh, r5
  FFF1D867  10                beq.s   loc_FFF1D86F  ; XREF OUT: 0xFFF1D86F:loc_FFF1D86F
  FFF1D868  4745              cmp     r4, r5
  FFF1D86A  15                beq.s   loc_FFF1D86F  ; XREF OUT: 0xFFF1D86F:loc_FFF1D86F
  FFF1D86B  6241              add     #4, r1
  FFF1D86D  2EEC              bra.b   loc_FFF1D859  ; XREF OUT: 0xFFF1D859:loc_FFF1D859
loc_FFF1D86F:
  ; XREF IN: 0xFFF1D867(Code_Near_Jump), 0xFFF1D86A(Code_Near_Jump)
  FFF1D86F  D11301            mov.w   2[r1], [r3]
  FFF1D872  02                rts
loc_FFF1D873:
  ; XREF IN: 0xFFF1D857(Code_Near_Jump), 0xFFF1D860(Code_Near_Jump)
  FFF1D873  02                rts
