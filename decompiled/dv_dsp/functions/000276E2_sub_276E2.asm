; ============================================================================
; Function: sub_276E2
; Address:  0x000276E2 - 0x0002772B (size=73 bytes, chunks=1)
; Callers (1):
;   <- 0x000277EF (sub_277D8) [Code_Near_Call]
; Callees (1):
;   -> 0x00024538 (sub_24538) [Code_Near_Call]
; ============================================================================

sub_276E2:
  ; XREF IN: 0x000277EF(Code_Near_Call)
  000276E2  3876              psh     T3, T2
  000276E4  50D5              pshboth XAR5
  000276E6  2247              mov     T0, T3
  000276E8  5271              mov     T3, hi(AC1)
  000276EA  105509            sfts    AC1, #9
  000276ED  2356              || mov T1, T2
  000276EF  EC01DE            amar    *AR0, XAR5
  000276F2  4514              || mov hi(AC1), T0
  000276F4  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  000276F8  2209              mov     AC0, AR1
  000276FA  5290              mov     AR1, hi(AC0)
  000276FC  4763              || bset FRCT
  000276FE  5808              mpy     T2, AC0
  00027700  3400              neg     AC0
  00027702  10053F            sfts    AC0, #-1
  00027705  043719            bcc     loc_27721, T3 <= #0  ; XREF OUT: 0x00027721:loc_27721
  00027708  7C000197          sub     #1, T3, AR1
  0002770C  529E              mov     AR1, BRC0
  0002770E  4693              bset    SATD
  00027710  ECA1BE            amar    *AR5, XAR3
  00027713  4B8A              || rptblocal loc_2771F  ; XREF OUT: 0x0002771F:loc_2771F
  00027715  D36116            mpym    *AR3, T2, AC1
  00027718  10553F            sfts    AC1, #-1
  0002771B  2401              add     AC0, AC1
  0002771D  4451              sfts    AC1, #1
loc_2771F:
  ; XREF IN: 0x00027713(Data_Informational)
  0002771F  BD63              mov     hi(AC1), *AR3+
loc_27721:
  ; XREF IN: 0x00027705(Code_Near_Jump)
  00027721  4662              bclr    FRCT
  00027723  4692              bclr    SATD
  00027725  50D4              popboth XAR5
  00027727  3A76              pop     T3, T2
  00027729  4804              ret
