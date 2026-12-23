; ============================================================================
; Function: sub_277D8
; Address:  0x000277D8 - 0x000277FA (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0x00026C05 (sub_26BD1) [Code_Near_Call]
;   <- 0x00029C01 (sub_29BCB) [Code_Near_Call]
; Callees (2):
;   -> 0x0002772B (sub_2772B) [Code_Near_Call]
;   -> 0x000276E2 (sub_276E2) [Code_Near_Call]
; ============================================================================

sub_277D8:
  ; XREF IN: 0x00026C05(Code_Near_Call), 0x00029C01(Code_Near_Call)
  000277D8  3876              psh     T3, T2
  000277DA  50D5              pshboth XAR5
  000277DC  4EFE              aadd    #-2, SP
  000277DE  EC01DE            amar    *AR0, XAR5
  000277E1  2346              || mov T0, T2
  000277E3  CA00              mov     AR2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000277E5  08FF43            call    sub_2772B  ; XREF OUT: 0x0002772B:sub_2772B
  000277E8  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  000277EA  ECA18E            amar    *AR5, XAR0
  000277ED  2364              || mov T2, T0
  000277EF  08FEF0            call    sub_276E2  ; XREF OUT: 0x000276E2:sub_276E2
  000277F2  4E02              aadd    #2, SP
  000277F4  50D4              popboth XAR5
  000277F6  3A76              pop     T3, T2
  000277F8  4804              ret
