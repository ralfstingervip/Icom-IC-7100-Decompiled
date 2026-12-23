; ============================================================================
; Function: sub_FFF357DF
; Address:  0xFFF357DF - 0xFFF35855 (size=118 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0AE91 (sub_FFF0AE55) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF3557A (sub_FFF3557A) [Code_Near_Call]
;   -> 0xFFF355BD (sub_FFF355BD) [Code_Near_Call]
;   -> 0xFFF3560A (sub_FFF3560A) [Code_Near_Call]
;   -> 0xFFF3563C (sub_FFF3563C) [Code_Near_Call]
;   -> 0xFFF35651 (sub_FFF35651) [Code_Near_Call]
;   -> 0xFFF35666 (sub_FFF35666) [Code_Near_Call]
; ============================================================================

sub_FFF357DF:
  ; XREF IN: 0xFFF0AE91(Code_Near_Call)
  FFF357DF  5B11              movu.b  r1, r1
  FFF357E1  6101              cmp     #0, r1
  FFF357E3  2013              beq.b   loc_FFF357F6  ; XREF OUT: 0xFFF357F6:loc_FFF357F6
  FFF357E5  6151              cmp     #5, r1
  FFF357E7  200F              beq.b   loc_FFF357F6  ; XREF OUT: 0xFFF357F6:loc_FFF357F6
  FFF357E9  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF357EF  F454              btst    #4, [r5].b
  FFF357F1  1D                bne.s   loc_FFF357F6  ; XREF OUT: 0xFFF357F6:loc_FFF357F6
  FFF357F2  6605              mov.l   #0, r5
  FFF357F4  2E5E              bra.b   loc_FFF35852  ; XREF OUT: 0xFFF35852:loc_FFF35852
loc_FFF357F6:
  ; XREF IN: 0xFFF357E3(Code_Near_Jump), 0xFFF357E7(Code_Near_Jump), 0xFFF357F1(Code_Near_Jump)
  FFF357F6  6101              cmp     #0, r1
  FFF357F8  201C              beq.b   loc_FFF35814  ; XREF OUT: 0xFFF35814:loc_FFF35814
  FFF357FA  6111              cmp     #1, r1
  FFF357FC  2022              beq.b   loc_FFF3581E  ; XREF OUT: 0xFFF3581E:loc_FFF3581E
  FFF357FE  6121              cmp     #2, r1
  FFF35800  2023              beq.b   loc_FFF35823  ; XREF OUT: 0xFFF35823:loc_FFF35823
  FFF35802  6131              cmp     #3, r1
  FFF35804  2024              beq.b   loc_FFF35828  ; XREF OUT: 0xFFF35828:loc_FFF35828
  FFF35806  6141              cmp     #4, r1
  FFF35808  2025              beq.b   loc_FFF3582D  ; XREF OUT: 0xFFF3582D:loc_FFF3582D
  FFF3580A  6151              cmp     #5, r1
  FFF3580C  2025              beq.b   loc_FFF35831  ; XREF OUT: 0xFFF35831:loc_FFF35831
  FFF3580E  6161              cmp     #6, r1
  FFF35810  2025              beq.b   loc_FFF35835  ; XREF OUT: 0xFFF35835:loc_FFF35835
  FFF35812  2E29              bra.b   loc_FFF3583B  ; XREF OUT: 0xFFF3583B:loc_FFF3583B
loc_FFF35814:
  ; XREF IN: 0xFFF357F8(Code_Near_Jump)
  FFF35814  FB4236340000      mov.l   #byte_3436, r4  ; XREF OUT: 0x00003436:byte_3436
  FFF3581A  5C44              movu.w  [r4], r4
  FFF3581C  2E21              bra.b   loc_FFF3583D  ; XREF OUT: 0xFFF3583D:loc_FFF3583D
loc_FFF3581E:
  ; XREF IN: 0xFFF357FC(Code_Near_Jump)
  FFF3581E  395CFD            bsr.w   sub_FFF3557A  ; XREF OUT: 0xFFF3557A:sub_FFF3557A
  FFF35821  2E17              bra.b   loc_FFF35838  ; XREF OUT: 0xFFF35838:loc_FFF35838
loc_FFF35823:
  ; XREF IN: 0xFFF35800(Code_Near_Jump)
  FFF35823  399AFD            bsr.w   sub_FFF355BD  ; XREF OUT: 0xFFF355BD:sub_FFF355BD
  FFF35826  2E12              bra.b   loc_FFF35838  ; XREF OUT: 0xFFF35838:loc_FFF35838
loc_FFF35828:
  ; XREF IN: 0xFFF35804(Code_Near_Jump)
  FFF35828  39E2FD            bsr.w   sub_FFF3560A  ; XREF OUT: 0xFFF3560A:sub_FFF3560A
  FFF3582B  2E0D              bra.b   loc_FFF35838  ; XREF OUT: 0xFFF35838:loc_FFF35838
loc_FFF3582D:
  ; XREF IN: 0xFFF35808(Code_Near_Jump)
  FFF3582D  390FFE            bsr.w   sub_FFF3563C  ; XREF OUT: 0xFFF3563C:sub_FFF3563C
  FFF35830  08                bra.s   loc_FFF35838  ; XREF OUT: 0xFFF35838:loc_FFF35838
loc_FFF35831:
  ; XREF IN: 0xFFF3580C(Code_Near_Jump)
  FFF35831  3920FE            bsr.w   sub_FFF35651  ; XREF OUT: 0xFFF35651:sub_FFF35651
  FFF35834  0C                bra.s   loc_FFF35838  ; XREF OUT: 0xFFF35838:loc_FFF35838
loc_FFF35835:
  ; XREF IN: 0xFFF35810(Code_Near_Jump)
  FFF35835  3931FE            bsr.w   sub_FFF35666  ; XREF OUT: 0xFFF35666:sub_FFF35666
loc_FFF35838:
  ; XREF IN: 0xFFF35821(Code_Near_Jump), 0xFFF35826(Code_Near_Jump), 0xFFF3582B(Code_Near_Jump), 0xFFF35830(Code_Near_Jump), 0xFFF35834(Code_Near_Jump)
  FFF35838  EF14              mov.l   r1, r4
  FFF3583A  0B                bra.s   loc_FFF3583D  ; XREF OUT: 0xFFF3583D:loc_FFF3583D
loc_FFF3583B:
  ; XREF IN: 0xFFF35812(Code_Near_Jump)
  FFF3583B  6604              mov.l   #0, r4
loc_FFF3583D:
  ; XREF IN: 0xFFF3581C(Code_Near_Jump), 0xFFF3583A(Code_Near_Jump)
  FFF3583D  76043704          cmp     #437h, r4
  FFF35841  2506              bleu.b  loc_FFF35847  ; XREF OUT: 0xFFF35847:loc_FFF35847
  FFF35843  FB4A3704          mov.l   #437h, r4
loc_FFF35847:
  ; XREF IN: 0xFFF35841(Code_Near_Jump)
  FFF35847  EF45              mov.l   r4, r5
  FFF35849  7615FF00          mul     #0FFh, r5
  FFF3584D  FD78953704        divu    #437h, r5
loc_FFF35852:
  ; XREF IN: 0xFFF357F4(Code_Near_Jump)
  FFF35852  5B51              movu.b  r5, r1
  FFF35854  02                rts
