; ============================================================================
; Function: sub_12AEA
; Address:  0x00012AEA - 0x00012B3D (size=83 bytes, chunks=1)
; Callers (1):
;   <- 0x000163BC (sub_1638A) [Code_Near_Call]
; ============================================================================

sub_12AEA:
  ; XREF IN: 0x000163BC(Code_Near_Call)
  00012AEA  EC31BE004A10      amar    *(#dword_9420), XAR3  ; XREF OUT: 0x00009420:dword_9420
  00012AF0  4C0B              rpt     #0Bh
  00012AF2  E66300            mov     #0, *AR3+
  00012AF5  ED31BF0049F4      mov     dbl(*(#dword_93E8)), XAR3  ; XREF OUT: 0x000093E8:dword_93E8
  00012AFB  EB31B5004A10      mov     XAR3, dbl(*(#dword_9420))  ; XREF OUT: 0x00009420:dword_9420
  00012B01  ED31BF0049FA      mov     dbl(*(#dword_93F4)), XAR3  ; XREF OUT: 0x000093F4:dword_93F4
  00012B07  EB31B5004A12      mov     XAR3, dbl(*(#dword_9424))  ; XREF OUT: 0x00009424:dword_9424
  00012B0D  ED31BF004A00      mov     dbl(*(#dword_9400)), XAR3  ; XREF OUT: 0x00009400:dword_9400
  00012B13  EB31B5004A14      mov     XAR3, dbl(*(#dword_9428))  ; XREF OUT: 0x00009428:dword_9428
  00012B19  ED31BF004A06      mov     dbl(*(#dword_940C)), XAR3  ; XREF OUT: 0x0000940C:dword_940C
  00012B1F  EB31B5004A16      mov     XAR3, dbl(*(#dword_942C))  ; XREF OUT: 0x0000942C:dword_942C
  00012B25  E63100004A18      mov     #0, *(#word_9430)  ; XREF OUT: 0x00009430:word_9430
  00012B2B  A9310051E4        mov     *(#word_A3C8), AR1  ; XREF OUT: 0x0000A3C8:word_A3C8
  00012B30  C931004A1A        mov     AR1, *(#word_9434)  ; XREF OUT: 0x00009434:word_9434
  00012B35  E63100004A19      mov     #0, *(#word_9432)  ; XREF OUT: 0x00009432:word_9432
  00012B3B  4804              ret
