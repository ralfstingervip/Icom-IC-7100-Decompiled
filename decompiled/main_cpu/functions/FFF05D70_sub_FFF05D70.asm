; ============================================================================
; Function: sub_FFF05D70
; Address:  0xFFF05D70 - 0xFFF05D96 (size=38 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF0F7EF (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF108B3 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF10E60 (sub_FFF10DEE) [Code_Near_Call]
;   <- 0xFFF17928 (sub_FFF17882) [Code_Near_Call]
;   <- 0xFFF1DF20 (sub_FFF1DECF) [Code_Near_Call]
;   <- 0xFFF21ABF (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF41BEA (sub_FFF4184B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF05C0F (sub_FFF05C0F) [Code_Near_Call]
;   -> 0xFFF24E94 (sub_FFF24E94) [Code_Near_Jump]
; ============================================================================

sub_FFF05D70:
  ; XREF IN: 0xFFF0F7EF(Code_Near_Call), 0xFFF108B3(Code_Near_Call), 0xFFF10E60(Code_Near_Call), 0xFFF17928(Code_Near_Call), 0xFFF1DF20(Code_Near_Call), 0xFFF21ABF(Code_Near_Call), 0xFFF41BEA(Code_Near_Call)
  FFF05D70  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF05D76  F457              btst    #7, [r5].b
  FFF05D78  201A              beq.b   loc_FFF05D92  ; XREF OUT: 0xFFF05D92:loc_FFF05D92
  FFF05D7A  FB528475F9FF      mov.l   #unk_FFF97584, r5  ; XREF OUT: 0xFFF97584:unk_FFF97584
  FFF05D80  FB329C020000      mov.l   #byte_29C, r3  ; XREF OUT: 0x0000029C:byte_29C
  FFF05D86  493507            add     7[r3], r5
  FFF05D89  F456              btst    #6, [r5].b
  FFF05D8B  1C                bne.s   loc_FFF05D8F  ; XREF OUT: 0xFFF05D8F:loc_FFF05D8F
  FFF05D8C  F455              btst    #5, [r5].b
  FFF05D8E  14                beq.s   loc_FFF05D92  ; XREF OUT: 0xFFF05D92:loc_FFF05D92
loc_FFF05D8F:
  ; XREF IN: 0xFFF05D8B(Code_Near_Jump)
  FFF05D8F  3980FE            bsr.w   sub_FFF05C0F  ; XREF OUT: 0xFFF05C0F:sub_FFF05C0F
loc_FFF05D92:
  ; XREF IN: 0xFFF05D78(Code_Near_Jump), 0xFFF05D8E(Code_Near_Jump)
  FFF05D92  0402F101          bra.a   sub_FFF24E94  ; XREF OUT: 0xFFF24E94:sub_FFF24E94
