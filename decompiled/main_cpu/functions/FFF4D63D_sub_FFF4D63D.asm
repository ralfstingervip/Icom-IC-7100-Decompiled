; ============================================================================
; Function: sub_FFF4D63D
; Address:  0xFFF4D63D - 0xFFF4D683 (size=70 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24F97 (sub_FFF24F65) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF4D633 (sub_FFF4D633) [Code_Near_Call]
;   -> 0xFFF287BA (sub_FFF287BA) [Code_Near_Jump]
;   -> 0xFFF4D633 (sub_FFF4D633) [Code_Near_Jump]
; ============================================================================

sub_FFF4D63D:
  ; XREF IN: 0xFFF24F97(Code_Near_Jump)
  FFF4D63D  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF4D643  5A45B105          movu.b  5B1h[r4], r5
  FFF4D647  6105              cmp     #0, r5
  FFF4D649  2039              beq.b   loc_FFF4D682  ; XREF OUT: 0xFFF4D682:loc_FFF4D682
  FFF4D64B  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4D651  B93D              movu.w  0Ah[r3], r5
  FFF4D653  755524            cmp     #24h, r5 ; '$'
  FFF4D656  2A2A              bgt.b   loc_FFF4D680  ; XREF OUT: 0xFFF4D680:loc_FFF4D680
  FFF4D658  FB42D6E60000      mov.l   #byte_E6D6, r4  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4D65E  5845              movu.b  [r4], r5
  FFF4D660  6105              cmp     #0, r5
  FFF4D662  2020              beq.b   loc_FFF4D682  ; XREF OUT: 0xFFF4D682:loc_FFF4D682
  FFF4D664  FB52D9E90000      mov.l   #byte_E9D9, r5  ; XREF OUT: 0x0000E9D9:byte_E9D9
  FFF4D66A  5855              movu.b  [r5], r5
  FFF4D66C  7555FA            cmp     #-6, r5
  FFF4D66F  2513              bleu.b  loc_FFF4D682  ; XREF OUT: 0xFFF4D682:loc_FFF4D682
  FFF4D671  39C2FF            bsr.w   sub_FFF4D633  ; XREF OUT: 0xFFF4D633:sub_FFF4D633
  FFF4D674  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4D67A  B939              movu.w  0Ah[r3], r1
  FFF4D67C  043EB1FD          bra.a   sub_FFF287BA  ; XREF OUT: 0xFFF287BA:sub_FFF287BA
loc_FFF4D680:
  ; XREF IN: 0xFFF4D656(Code_Near_Jump)
  FFF4D680  2EB3              bra.b   sub_FFF4D633  ; XREF OUT: 0xFFF4D633:sub_FFF4D633
loc_FFF4D682:
  ; XREF IN: 0xFFF4D649(Code_Near_Jump), 0xFFF4D662(Code_Near_Jump), 0xFFF4D66F(Code_Near_Jump)
  FFF4D682  02                rts
