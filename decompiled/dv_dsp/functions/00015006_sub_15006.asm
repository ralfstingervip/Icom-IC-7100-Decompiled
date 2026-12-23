; ============================================================================
; Function: sub_15006
; Address:  0x00015006 - 0x00015091 (size=139 bytes, chunks=1)
; Callers (2):
;   <- 0x00015589 (sub_15091) [Code_Near_Call]
;   <- 0x0001559A (sub_15091) [Code_Near_Call]
; ============================================================================

sub_15006:
  ; XREF IN: 0x00015589(Code_Near_Call), 0x0001559A(Code_Near_Call)
  00015006  A9310047E9        mov     *(#word_8FD2), AR1  ; XREF OUT: 0x00008FD2:word_8FD2
  0001500B  6389              bcc     loc_15014, AR1 == #0  ; XREF OUT: 0x00015014:loc_15014
  0001500D  4219              sub     #1, AR1
  0001500F  C9310047E9        mov     AR1, *(#word_8FD2)  ; XREF OUT: 0x00008FD2:word_8FD2
loc_15014:
  ; XREF IN: 0x0001500B(Code_Near_Jump)
  00015014  A0310047EA        mov     *(#word_8FD4), AC0  ; XREF OUT: 0x00008FD4:word_8FD4
  00015019  A1310047EC        mov     *(#word_8FD8), AC1  ; XREF OUT: 0x00008FD8:word_8FD8
  0001501E  AC310047E6        mov     *(#word_8FCC), AR4  ; XREF OUT: 0x00008FCC:word_8FCC
  00015023  768000B0          bfxtr   #8000h, AC0, AR3
  00015027  768000A1          bfxtr   #8000h, AC1, AR2
  0001502B  22C9              mov     AR4, AR1
  0001502D  240B              add     AC0, AR3
  0001502F  241A              add     AC1, AR2
  00015031  444B              sfts    AR3, #-1
  00015033  444A              sfts    AR2, #-1
  00015035  26B9              sub     AR3, AR1
  00015037  26A9              sub     AR2, AR1
  00015039  2290              mov     AR1, AC0
  0001503B  100537            sfts    AC0, #-9
  0001503E  76FFC0A0          bfxtr   #0FFC0h, AC0, AR2
  00015042  249A              add     AR1, AR2
  00015044  22A0              mov     AR2, AC0
  00015046  100536            sfts    AC0, #-10
  00015049  220A              mov     AC0, AR2
  0001504B  041A36            bcc     loc_15084, AR2 != #0  ; XREF OUT: 0x00015084:loc_15084
  0001504E  04491C            bcc     loc_1506D, AR1 > #0  ; XREF OUT: 0x0001506D:loc_1506D
  00015051  04593B            bcc     locret_1508F, AR1 >= #0  ; XREF OUT: 0x0001508F:locret_1508F
  00015054  7B00019C          add     #1, AR4, AR1
  00015058  C9310047E6        mov     AR1, *(#word_8FCC)  ; XREF OUT: 0x00008FCC:word_8FCC
  0001505D  A9310047E9        mov     *(#word_8FD2), AR1  ; XREF OUT: 0x00008FD2:word_8FD2
  00015062  9619              xcc     AR1 != #0
  00015064  F73100020047E6    add     #2, *(#word_8FCC)  ; XREF OUT: 0x00008FCC:word_8FCC
  0001506B  4A22              b       locret_1508F  ; XREF OUT: 0x0001508F:locret_1508F
loc_1506D:
  ; XREF IN: 0x0001504E(Code_Near_Jump)
  0001506D  F731FFFF0047E6    add     #-1, *(#word_8FCC)  ; XREF OUT: 0x00008FCC:word_8FCC
  00015074  A9310047E9        mov     *(#word_8FD2), AR1  ; XREF OUT: 0x00008FD2:word_8FD2
  00015079  9619              xcc     AR1 != #0
  0001507B  F731FFFE0047E6    add     #-2, *(#word_8FCC)  ; XREF OUT: 0x00008FCC:word_8FCC
  00015082  4A0B              b       locret_1508F  ; XREF OUT: 0x0001508F:locret_1508F
loc_15084:
  ; XREF IN: 0x0001504B(Code_Near_Jump)
  00015084  D8319A0047E6      sub     AR2, *(#word_8FCC), AR1  ; XREF OUT: 0x00008FCC:word_8FCC
  0001508A  C9310047E6        mov     AR1, *(#word_8FCC)  ; XREF OUT: 0x00008FCC:word_8FCC
locret_1508F:
  ; XREF IN: 0x00015051(Code_Near_Jump), 0x0001506B(Code_Near_Jump), 0x00015082(Code_Near_Jump)
  0001508F  4804              ret
