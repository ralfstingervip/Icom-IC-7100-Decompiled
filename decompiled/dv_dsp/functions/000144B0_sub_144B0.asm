; ============================================================================
; Function: sub_144B0
; Address:  0x000144B0 - 0x000144ED (size=61 bytes, chunks=1)
; Callers (2):
;   <- 0x00015A92 (sub_15A70) [Code_Near_Call]
;   <- 0x00015AAB (sub_15A70) [Code_Near_Call]
; Callees (3):
;   -> 0x000140A4 (sub_140A4) [Code_Near_Call]
;   -> 0x00016D0D (sub_16D0D) [Code_Near_Call]
;   -> 0x00016D94 (sub_16D94) [Code_Near_Call]
; ============================================================================

sub_144B0:
  ; XREF IN: 0x00015A92(Code_Near_Call), 0x00015AAB(Code_Near_Call)
  000144B0  50D5              pshboth XAR5
  000144B2  A931002DF8        mov     *(#word_5BF0), AR1  ; XREF OUT: 0x00005BF0:word_5BF0
  000144B7  04192F            bcc     loc_144E9, AR1 != #0  ; XREF OUT: 0x000144E9:loc_144E9
  000144BA  08FBE7            call    sub_140A4  ; XREF OUT: 0x000140A4:sub_140A4
  000144BD  EC31DE001924      amar    *(#word_3248), XAR5  ; XREF OUT: 0x00003248:word_3248
  000144C3  ECA18E            amar    *AR5, XAR0
  000144C6  3D14              || mov #1, T0
  000144C8  B40F0BF6          amar    *+AR0(#0BF6h)
  000144CC  6C016D0D          call    sub_16D0D  ; XREF OUT: 0x00016D0D:sub_16D0D
  000144D0  ECA18E            amar    *AR5, XAR0
  000144D3  3D14              || mov #1, T0
  000144D5  B40F0BEC          amar    *+AR0(#0BECh)
  000144D9  6C016D94          call    sub_16D94  ; XREF OUT: 0x00016D94:sub_16D94
  000144DD  E63100002DF7      mov     #0, *(#word_5BEE)  ; XREF OUT: 0x00005BEE:word_5BEE
  000144E3  E63101002DF8      mov     #1, *(#word_5BF0)  ; XREF OUT: 0x00005BF0:word_5BF0
loc_144E9:
  ; XREF IN: 0x000144B7(Code_Near_Jump)
  000144E9  50D4              popboth XAR5
  000144EB  4804              ret
