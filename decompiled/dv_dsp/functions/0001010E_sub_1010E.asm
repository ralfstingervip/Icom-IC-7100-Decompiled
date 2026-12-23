; ============================================================================
; Function: sub_1010E
; Address:  0x0001010E - 0x00010133 (size=37 bytes, chunks=1)
; Callers (11):
;   <- 0x000101FB (sub_1017B) [Code_Near_Call]
;   <- 0x0001037B (sub_1017B) [Code_Near_Call]
;   <- 0x0001044D (sub_1017B) [Code_Near_Call]
;   <- 0x000104E7 (sub_1017B) [Code_Near_Call]
;   <- 0x0001058B (sub_1017B) [Code_Near_Call]
;   <- 0x000108C5 (sub_1017B) [Code_Near_Call]
;   <- 0x000109A5 (sub_1017B) [Code_Near_Call]
;   <- 0x00010D61 (sub_10CDC) [Code_Near_Call]
;   <- 0x00010E35 (sub_10CDC) [Code_Near_Call]
;   <- 0x0001111A (sub_10CDC) [Code_Near_Call]
;   <- 0x00011249 (sub_10CDC) [Code_Near_Call]
; ============================================================================

sub_1010E:
  ; XREF IN: 0x000101FB(Code_Near_Call), 0x0001037B(Code_Near_Call), 0x0001044D(Code_Near_Call), 0x000104E7(Code_Near_Call), 0x0001058B(Code_Near_Call), 0x000108C5(Code_Near_Call), 0x000109A5(Code_Near_Call), 0x00010D61(Code_Near_Call), ... (+3)
  0001010E  A001              mov     *AR0, AC0
  00010110  EC0C08            btst    @6, AC0, TC1
  00010113  3C09              mov     #0, AR1
  00010115  3C19              mov     #1, AR1
  00010117  9EE4              xccpart TC1
  00010119  760008A0          bfxtr   #8, AC0, AR2
  0001011D  2CA9              xor     AR2, AR1
  0001011F  5000              sftl    AC0, #1
  00010121  239A              || mov AR1, AR2
  00010123  240A              add     AC0, AR2
  00010125  18FF0A            and     #0FFh, AR2, AC0
  00010128  C001              mov     AC0, *AR0
  0001012A  1801A4            and     #1, T0, AR2
  0001012D  2CA9              xor     AR2, AR1
  0001012F  2294              mov     AR1, T0
  00010131  4804              ret
