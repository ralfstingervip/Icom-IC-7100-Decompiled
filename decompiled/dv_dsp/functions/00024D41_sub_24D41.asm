; ============================================================================
; Function: sub_24D41
; Address:  0x00024D41 - 0x00024D78 (size=55 bytes, chunks=1)
; Callers (2):
;   <- 0x00016CE3 (sub_16CE1) [Code_Near_Call]
;   <- 0x0002509B (sub_24D78) [Code_Near_Call]
; Callees (2):
;   -> 0x0002A937 (sub_2A937) [Code_Near_Call]
;   -> 0x0002A9B6 (sub_2A9B6) [Code_Near_Call]
; ============================================================================

sub_24D41:
  ; XREF IN: 0x00016CE3(Code_Near_Call), 0x0002509B(Code_Near_Call)
  00024D41  3876              psh     T3, T2
  00024D43  50D5              pshboth XAR5
  00024D45  2257              mov     T1, T3
  00024D47  EC01DE            amar    *AR0, XAR5
  00024D4A  2346              || mov T0, T2
  00024D4C  6C02A937          call    sub_2A937  ; XREF OUT: 0x0002A937:sub_2A937
  00024D50  3C49              mov     #4, AR1
  00024D52  124C90            cmp     T0 != AR1, TC1
  00024D55  76002068          mov     #20h, T2
  00024D59  9EF4              xccpart !TC1
  00024D5B  ECA18E            amar    *AR5, XAR0
  00024D5E  2375              || mov T3, T1
  00024D60  C6AD0A58          mov     T2, *AR5(#0A58h)
  00024D64  B40F0A57          amar    *+AR0(#0A57h)
  00024D68  2264              mov     T2, T0
  00024D6A  6C02A9B6          call    sub_2A9B6  ; XREF OUT: 0x0002A9B6:sub_2A9B6
  00024D6E  50D4              popboth XAR5
  00024D70  3A76              pop     T3, T2
  00024D72  76400048          mov     #4000h, T0
  00024D76  4804              ret
