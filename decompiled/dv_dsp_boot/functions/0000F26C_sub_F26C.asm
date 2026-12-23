; ============================================================================
; Function: sub_F26C
; Address:  0x0000F26C - 0x0000F2AA (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F2DA (_c_int00) [Code_Near_Call]
; Callees (1):
;   -> 0x0000F303 (unknown) [Code_Near_Call]
; ============================================================================

sub_F26C:
  ; XREF IN: 0x0000F2DA(Code_Near_Call)
  0000F26C  5066              psh     T2
  0000F26E  ED3108002CA6      mov     dbl(*(#dword_594C)), AC0  ; XREF OUT: 0x0000594C:dword_594C
  0000F274  2246              mov     T0, T2
  0000F276  9200              call    AC0
  0000F278  ED3108002CAC      mov     dbl(*(#dword_5958)), AC0  ; XREF OUT: 0x00005958:dword_5958
  0000F27E  6500              bcc     loc_F28A, AC0 == #0  ; XREF OUT: 0x0000F28A:loc_F28A
  0000F280  ED3108002CAC      mov     dbl(*(#dword_5958)), AC0  ; XREF OUT: 0x00005958:dword_5958
  0000F286  2264              mov     T2, T0
  0000F288  9200              call    AC0
loc_F28A:
  ; XREF IN: 0x0000F27E(Code_Near_Jump)
  0000F28A  ED3108002CAA      mov     dbl(*(#dword_5954)), AC0  ; XREF OUT: 0x00005954:dword_5954
  0000F290  6400              bcc     loc_F29A, AC0 == #0  ; XREF OUT: 0x0000F29A:loc_F29A
  0000F292  ED3108002CAA      mov     dbl(*(#dword_5954)), AC0  ; XREF OUT: 0x00005954:dword_5954
  0000F298  9200              call    AC0
loc_F29A:
  ; XREF IN: 0x0000F290(Code_Near_Jump)
  0000F29A  ED3108002CA8      mov     dbl(*(#dword_5950)), AC0  ; XREF OUT: 0x00005950:dword_5950
  0000F2A0  9200              call    AC0
  0000F2A2  6C00F303          call    byte_F303  ; XREF OUT: 0x0000F303:byte_F303
  0000F2A6  5062              pop     T2
  0000F2A8  4804              ret
