; ============================================================================
; Function: sub_FFF17212
; Address:  0xFFF17212 - 0xFFF1727B (size=105 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF169AF (sub_FFF16962) [Code_Near_Call]
; ============================================================================

sub_FFF17212:
  ; XREF IN: 0xFFF169AF(Code_Near_Call)
  FFF17212  7EA6              push.l  r6
  FFF17214  FB5250050000      mov.l   #byte_550, r5  ; XREF OUT: 0x00000550:byte_550
  FFF1721A  595FFC            movu.b  0FCh[r5], r15
  FFF1721D  6601              mov.l   #0, r1
  FFF1721F  FB620C060000      mov.l   #byte_60C, r6  ; XREF OUT: 0x0000060C:byte_60C
  FFF17225  EF13              mov.l   r1, r3
  FFF17227  EF64              mov.l   r6, r4
  FFF17229  EF12              mov.l   r1, r2
  FFF1722B  2E0D              bra.b   loc_FFF17238  ; XREF OUT: 0xFFF17238:loc_FFF17238
loc_FFF1722D:
  ; XREF IN: 0xFFF1723A(Code_Near_Jump)
  FFF1722D  5845              movu.b  [r4], r5
  FFF1722F  755520            cmp     #20h, r5 ; ' '
  FFF17232  1A                bne.s   loc_FFF1723C  ; XREF OUT: 0xFFF1723C:loc_FFF1723C
  FFF17233  FD2042            mov.b   r2, [r4+]
  FFF17236  6213              add     #1, r3
loc_FFF17238:
  ; XREF IN: 0xFFF1722B(Code_Near_Jump)
  FFF17238  47F3              cmp     r15, r3
  FFF1723A  29F3              blt.b   loc_FFF1722D  ; XREF OUT: 0xFFF1722D:loc_FFF1722D
loc_FFF1723C:
  ; XREF IN: 0xFFF17232(Code_Near_Jump)
  FFF1723C  71F4FF            add     #-1, r15, r4
  FFF1723F  2E0E              bra.b   loc_FFF1724D  ; XREF OUT: 0xFFF1724D:loc_FFF1724D
loc_FFF17241:
  ; XREF IN: 0xFFF17252(Code_Near_Jump)
  FFF17241  FEC465            movu.b  [r4, r6], r5
  FFF17244  6195              cmp     #9, r5
  FFF17246  2A05              bgt.b   loc_FFF1724B  ; XREF OUT: 0xFFF1724B:loc_FFF1724B
  FFF17248  EF41              mov.l   r4, r1
  FFF1724A  0A                bra.s   loc_FFF17254  ; XREF OUT: 0xFFF17254:loc_FFF17254
loc_FFF1724B:
  ; XREF IN: 0xFFF17246(Code_Near_Jump)
  FFF1724B  6014              sub     #1, r4
loc_FFF1724D:
  ; XREF IN: 0xFFF1723F(Code_Near_Jump)
  FFF1724D  5B44              movu.b  r4, r4
  FFF1724F  7554FF            cmp     #-1, r4
  FFF17252  21EF              bne.b   loc_FFF17241  ; XREF OUT: 0xFFF17241:loc_FFF17241
loc_FFF17254:
  ; XREF IN: 0xFFF1724A(Code_Near_Jump)
  FFF17254  71F4FF            add     #-1, r15, r4
  FFF17257  4B64              add     r6, r4
  FFF17259  6602              mov.l   #0, r2
  FFF1725B  5B11              movu.b  r1, r1
  FFF1725D  2E17              bra.b   loc_FFF17274  ; XREF OUT: 0xFFF17274:loc_FFF17274
loc_FFF1725F:
  ; XREF IN: 0xFFF17276(Code_Near_Jump)
  FFF1725F  47F1              cmp     r15, r1
  FFF17261  280C              bge.b   loc_FFF1726D  ; XREF OUT: 0xFFF1726D:loc_FFF1726D
  FFF17263  FEC165            movu.b  [r1, r6], r5
  FFF17266  6011              sub     #1, r1
  FFF17268  5B11              movu.b  r1, r1
  FFF1726A  C345              mov.b   r5, [r4]
  FFF1726C  0C                bra.s   loc_FFF17270  ; XREF OUT: 0xFFF17270:loc_FFF17270
loc_FFF1726D:
  ; XREF IN: 0xFFF17261(Code_Near_Jump)
  FFF1726D  F84400            mov.b   #0, [r4]
loc_FFF17270:
  ; XREF IN: 0xFFF1726C(Code_Near_Jump)
  FFF17270  6212              add     #1, r2
  FFF17272  6014              sub     #1, r4
loc_FFF17274:
  ; XREF IN: 0xFFF1725D(Code_Near_Jump)
  FFF17274  47F2              cmp     r15, r2
  FFF17276  29E9              blt.b   loc_FFF1725F  ; XREF OUT: 0xFFF1725F:loc_FFF1725F
  FFF17278  3F6601            rtsd    #4, r6-r6
