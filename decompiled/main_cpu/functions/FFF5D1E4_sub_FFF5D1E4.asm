; ============================================================================
; Function: sub_FFF5D1E4
; Address:  0xFFF5D1E4 - 0xFFF5D22B (size=71 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF60190 (sub_FFF600ED) [Code_Near_Call]
;   <- 0xFFF6023C (sub_FFF60206) [Code_Near_Call]
;   <- 0xFFF6031E (sub_FFF60259) [Code_Near_Call]
;   <- 0xFFF6043C (sub_FFF6032E) [Code_Near_Call]
;   <- 0xFFF605F9 (sub_FFF604CE) [Code_Near_Call]
;   <- 0xFFF60719 (sub_FFF60606) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5F3 (sub_FFF7B5F3) [Code_Near_Call]
; ============================================================================

sub_FFF5D1E4:
  ; XREF IN: 0xFFF60190(Code_Near_Call), 0xFFF6023C(Code_Near_Call), 0xFFF6031E(Code_Near_Call), 0xFFF6043C(Code_Near_Call), 0xFFF605F9(Code_Near_Call), 0xFFF60719(Code_Near_Call)
  FFF5D1E4  6E67              pushm   r6-r7
  FFF5D1E6  EF37              mov.l   r3, r7
  FFF5D1E8  6606              mov.l   #0, r6
  FFF5D1EA  6101              cmp     #0, r1
  FFF5D1EC  203A              beq.b   loc_FFF5D226  ; XREF OUT: 0xFFF5D226:loc_FFF5D226
  FFF5D1EE  5B24              movu.b  r2, r4
  FFF5D1F0  4B14              add     r1, r4
  FFF5D1F2  FD3C45            movu.b  [-r4], r5
  FFF5D1F5  75557E            cmp     #7Eh, r5 ; '~'
  FFF5D1F8  13                beq.s   loc_FFF5D1FB  ; XREF OUT: 0xFFF5D1FB:loc_FFF5D1FB
  FFF5D1F9  6616              mov.l   #1, r6
loc_FFF5D1FB:
  ; XREF IN: 0xFFF5D1F8(Code_Near_Jump), 0xFFF5D211(Code_Near_Jump)
  FFF5D1FB  75557E            cmp     #7Eh, r5 ; '~'
  FFF5D1FE  2015              beq.b   loc_FFF5D213  ; XREF OUT: 0xFFF5D213:loc_FFF5D213
  FFF5D200  4741              cmp     r4, r1
  FFF5D202  201F              beq.b   loc_FFF5D221  ; XREF OUT: 0xFFF5D221:loc_FFF5D221
  FFF5D204  755530            cmp     #30h, r5 ; '0'
  FFF5D207  291A              blt.b   loc_FFF5D221  ; XREF OUT: 0xFFF5D221:loc_FFF5D221
  FFF5D209  755539            cmp     #39h, r5 ; '9'
  FFF5D20C  2A15              bgt.b   loc_FFF5D221  ; XREF OUT: 0xFFF5D221:loc_FFF5D221
  FFF5D20E  FD3C45            movu.b  [-r4], r5
  FFF5D211  2EEA              bra.b   loc_FFF5D1FB  ; XREF OUT: 0xFFF5D1FB:loc_FFF5D1FB
loc_FFF5D213:
  ; XREF IN: 0xFFF5D1FE(Code_Near_Jump)
  FFF5D213  6106              cmp     #0, r6
  FFF5D215  200C              beq.b   loc_FFF5D221  ; XREF OUT: 0xFFF5D221:loc_FFF5D221
  FFF5D217  714101            add     #1, r4, r1
  FFF5D21A  05D9E301          bsr.a   sub_FFF7B5F3  ; XREF OUT: 0xFFF7B5F3:sub_FFF7B5F3
  FFF5D21E  4B16              add     r1, r6
  FFF5D220  0B                bra.s   loc_FFF5D223  ; XREF OUT: 0xFFF5D223:loc_FFF5D223
loc_FFF5D221:
  ; XREF IN: 0xFFF5D202(Code_Near_Jump), 0xFFF5D207(Code_Near_Jump), 0xFFF5D20C(Code_Near_Jump), 0xFFF5D215(Code_Near_Jump)
  FFF5D221  6616              mov.l   #1, r6
loc_FFF5D223:
  ; XREF IN: 0xFFF5D220(Code_Near_Jump)
  FFF5D223  FC1376            max     r7, r6
loc_FFF5D226:
  ; XREF IN: 0xFFF5D1EC(Code_Near_Jump)
  FFF5D226  EF61              mov.l   r6, r1
  FFF5D228  3F6702            rtsd    #8, r6-r7
