; ============================================================================
; Function: sub_13D0B
; Address:  0x00013D0B - 0x00013D96 (size=139 bytes, chunks=1)
; Callers (1):
;   <- 0x00016378 (sub_16355) [Code_Near_Call]
; Callees (4):
;   -> 0x00013BBC (sub_13BBC) [Code_Near_Call]
;   -> 0x00016CBF (sub_16CBF) [Code_Near_Call]
;   -> 0x00016D23 (sub_16D23) [Code_Near_Call]
;   -> 0x00013C83 (sub_13C83) [Code_Near_Call]
; ============================================================================

sub_13D0B:
  ; XREF IN: 0x00016378(Code_Near_Call)
  00013D0B  5066              psh     T2
  00013D0D  50D5              pshboth XAR5
  00013D0F  4EFB              aadd    #-5, SP
  00013D11  A631002D06        mov     *(#word_5A0C), T2  ; XREF OUT: 0x00005A0C:word_5A0C
  00013D16  A931002DF9        mov     *(#word_5BF2), AR1  ; XREF OUT: 0x00005BF2:word_5BF2
  00013D1B  040970            bcc     loc_13D8E, AR1 == #0  ; XREF OUT: 0x00013D8E:loc_13D8E
  00013D1E  E63100002DF9      mov     #0, *(#word_5BF2)  ; XREF OUT: 0x00005BF2:word_5BF2
  00013D24  2264              mov     T2, T0
  00013D26  08FE93            call    sub_13BBC  ; XREF OUT: 0x00013BBC:sub_13BBC
  00013D29  EC31DE001924      amar    *(#word_3248), XAR5  ; XREF OUT: 0x00003248:word_3248
  00013D2F  3C0C              mov     #0, AR4
  00013D31  ECA18E            amar    *AR5, XAR0
  00013D34  3D0B              || mov #0, AR3
  00013D36  AA31002DF6        mov     *(#word_5BEC), AR2  ; XREF OUT: 0x00005BEC:word_5BEC
  00013D3B  ECA19E            amar    *AR5, XAR1
  00013D3E  3D04              || mov #0, T0
  00013D40  EB00D5            mov     XAR5, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00013D43  2365              || mov T2, T1
  00013D45  B40F1439          amar    *+AR0(#1439h)
  00013D49  B42F13E5          amar    *+AR1(#13E5h)
  00013D4D  6C016CBF          call    sub_16CBF  ; XREF OUT: 0x00016CBF:sub_16CBF
  00013D51  2264              mov     T2, T0
  00013D53  08FE66            call    sub_13BBC  ; XREF OUT: 0x00013BBC:sub_13BBC
  00013D56  EB00D5            mov     XAR5, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00013D59  3C04              mov     #0, T0
  00013D5B  2365              || mov T2, T1
  00013D5D  ECA18E            amar    *AR5, XAR0
  00013D60  3D1B              || mov #1, AR3
  00013D62  AA31002DF6        mov     *(#word_5BEC), AR2  ; XREF OUT: 0x00005BEC:word_5BEC
  00013D67  ECA19E            amar    *AR5, XAR1
  00013D6A  3D0C              || mov #0, AR4
  00013D6C  B40F1439          amar    *+AR0(#1439h)
  00013D70  B42F13E5          amar    *+AR1(#13E5h)
  00013D74  6C016CBF          call    sub_16CBF  ; XREF OUT: 0x00016CBF:sub_16CBF
  00013D78  7D800094          and     #8000h, T0, AR1
  00013D7C  6689              bcc     loc_13D8B, AR1 == #0  ; XREF OUT: 0x00013D8B:loc_13D8B
  00013D7E  9048              mov     XSP, XAR0
  00013D80  ECA19E            amar    *AR5, XAR1
  00013D83  B40F0002          amar    *+AR0(#2)
  00013D87  6C016D23          call    sub_16D23  ; XREF OUT: 0x00016D23:sub_16D23
loc_13D8B:
  ; XREF IN: 0x00013D7C(Code_Near_Jump)
  00013D8B  08FEF5            call    sub_13C83  ; XREF OUT: 0x00013C83:sub_13C83
loc_13D8E:
  ; XREF IN: 0x00013D1B(Code_Near_Jump)
  00013D8E  4E05              aadd    #5, SP
  00013D90  50D4              popboth XAR5
  00013D92  5062              pop     T2
  00013D94  4804              ret
