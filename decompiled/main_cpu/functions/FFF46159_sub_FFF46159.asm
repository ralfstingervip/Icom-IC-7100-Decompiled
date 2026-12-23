; ============================================================================
; Function: sub_FFF46159
; Address:  0xFFF46159 - 0xFFF461A7 (size=219 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF28DD9 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F56 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290BB (sub_FFF28FBC) [Code_Near_Call]
; Callees (18):
;   -> 0xFFF47001 (sub_FFF47001) [Code_Near_Call]
;   -> 0xFFF486BB (sub_FFF486BB) [Code_Near_Call]
;   -> 0xFFF46310 (sub_FFF46310) [Code_Near_Call]
;   -> 0xFFF46306 (sub_FFF46306) [Code_Near_Call]
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF4AC5D (sub_FFF4AC5D) [Code_Near_Call]
;   -> 0xFFF47120 (sub_FFF47120) [Code_Near_Call]
;   -> 0xFFF4957B (sub_FFF4957B) [Code_Near_Call]
;   -> 0xFFF497E4 (sub_FFF497E4) [Code_Near_Call]
;   -> 0xFFF487F3 (sub_FFF487F3) [Code_Near_Call]
;   -> 0xFFF498AF (sub_FFF498AF) [Code_Near_Call]
;   -> 0xFFF46298 (sub_FFF46298) [Code_Near_Call]
;   -> 0xFFF463A8 (sub_FFF463A8) [Code_Near_Call]
;   -> 0xFFF45522 (sub_FFF45522) [Code_Near_Call]
;   -> 0xFFF4F482 (sub_FFF4F482) [Code_Near_Call]
;   -> 0xFFF4F393 (sub_FFF4F393) [Code_Near_Call]
;   -> 0xFFF47A2A (sub_FFF47A2A) [Code_Near_Call]
;   -> 0xFFF4655C (sub_FFF4655C) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF46159..0xFFF461A7 ---
sub_FFF46159:
  ; XREF IN: 0xFFF28DD9(Code_Near_Call), 0xFFF28F56(Code_Near_Call), 0xFFF290BB(Code_Near_Call)
  FFF46159  FB4248C30000      mov.l   #byte_C348, r4  ; XREF OUT: 0x0000C348:byte_C348
  FFF4615F  B0C5              movu.b  2[r4], r5
  FFF46161  6115              cmp     #1, r5
  FFF46163  1D                bne.s   loc_FFF46168  ; XREF OUT: 0xFFF46168:loc_FFF46168
  FFF46164  059D0E00          bsr.a   sub_FFF47001  ; XREF OUT: 0xFFF47001:sub_FFF47001
loc_FFF46168:
  ; XREF IN: 0xFFF46163(Code_Near_Jump)
  FFF46168  05532500          bsr.a   sub_FFF486BB  ; XREF OUT: 0xFFF486BB:sub_FFF486BB
  FFF4616C  FB4248C30000      mov.l   #byte_C348, r4  ; XREF OUT: 0x0000C348:byte_C348
  FFF46172  5845              movu.b  [r4], r5
  FFF46174  6105              cmp     #0, r5
  FFF46176  1E                bne.s   loc_FFF4617C  ; XREF OUT: 0xFFF4617C:loc_FFF4617C
  FFF46177  399901            bsr.w   sub_FFF46310  ; XREF OUT: 0xFFF46310:sub_FFF46310
  FFF4617A  2E14              bra.b   loc_FFF4618E  ; XREF OUT: 0xFFF4618E:loc_FFF4618E
loc_FFF4617C:
  ; XREF IN: 0xFFF46176(Code_Near_Jump)
  FFF4617C  398A01            bsr.w   sub_FFF46306  ; XREF OUT: 0xFFF46306:sub_FFF46306
  FFF4617F  05B7EC00          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF46183  6101              cmp     #0, r1
  FFF46185  15                beq.s   loc_FFF4618A  ; XREF OUT: 0xFFF4618A:loc_FFF4618A
  FFF46186  05D74A00          bsr.a   sub_FFF4AC5D  ; XREF OUT: 0xFFF4AC5D:sub_FFF4AC5D
loc_FFF4618A:
  ; XREF IN: 0xFFF46185(Code_Near_Jump)
  FFF4618A  05960F00          bsr.a   sub_FFF47120  ; XREF OUT: 0xFFF47120:sub_FFF47120
loc_FFF4618E:
  ; XREF IN: 0xFFF4617A(Code_Near_Jump)
  FFF4618E  05ED3300          bsr.a   sub_FFF4957B  ; XREF OUT: 0xFFF4957B:sub_FFF4957B
  FFF46192  05523600          bsr.a   sub_FFF497E4  ; XREF OUT: 0xFFF497E4:sub_FFF497E4
  FFF46196  055D2600          bsr.a   sub_FFF487F3  ; XREF OUT: 0xFFF487F3:sub_FFF487F3
  FFF4619A  05153700          bsr.a   sub_FFF498AF  ; XREF OUT: 0xFFF498AF:sub_FFF498AF
  FFF4619E  39FA00            bsr.w   sub_FFF46298  ; XREF OUT: 0xFFF46298:sub_FFF46298
  FFF461A1  390702            bsr.w   sub_FFF463A8  ; XREF OUT: 0xFFF463A8:sub_FFF463A8
  FFF461A4  382B03            bra.w   loc_FFF464CF  ; XREF OUT: 0xFFF464CF:loc_FFF464CF
; --- Chunk 0xFFF464CF..0xFFF4655C ---
loc_FFF464CF:
  ; XREF IN: 0xFFF461A4(Code_Near_Jump)
  FFF464CF  7EA6              push.l  r6
  FFF464D1  6080              sub     #8, sp
  FFF464D3  FB52CDDB0000      mov.l   #byte_DBCD, r5  ; XREF OUT: 0x0000DBCD:byte_DBCD
  FFF464D9  F453              btst    #3, [r5].b
  FFF464DB  207E              beq.b   loc_FFF46559  ; XREF OUT: 0xFFF46559:loc_FFF46559
  FFF464DD  F05B              bclr    #3, [r5].b
  FFF464DF  EF01              mov.l   sp, r1
  FFF464E1  0541F0FF          bsr.a   sub_FFF45522  ; XREF OUT: 0xFFF45522:sub_FFF45522
  FFF464E5  5806              movu.b  0Ch+var_C[sp], r6
  FFF464E7  FDA465            shar    #4, r6, r5
  FFF464EA  5B55              movu.b  r5, r5
  FFF464EC  64F6              and     #0Fh, r6
  FFF464EE  6125              cmp     #2, r5
  FFF464F0  200C              beq.b   loc_FFF464FC  ; XREF OUT: 0xFFF464FC:loc_FFF464FC
  FFF464F2  6135              cmp     #3, r5
  FFF464F4  202E              beq.b   loc_FFF46522  ; XREF OUT: 0xFFF46522:loc_FFF46522
  FFF464F6  6145              cmp     #4, r5
  FFF464F8  2058              beq.b   loc_FFF46550  ; XREF OUT: 0xFFF46550:loc_FFF46550
  FFF464FA  2E5F              bra.b   loc_FFF46559  ; XREF OUT: 0xFFF46559:loc_FFF46559
loc_FFF464FC:
  ; XREF IN: 0xFFF464F0(Code_Near_Jump)
  FFF464FC  FB52E0E90000      mov.l   #byte_E9E0, r5  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF46502  F453              btst    #3, [r5].b
  FFF46504  2055              beq.b   loc_FFF46559  ; XREF OUT: 0xFFF46559:loc_FFF46559
  FFF46506  6116              cmp     #1, r6
  FFF46508  2351              bltu.b  loc_FFF46559  ; XREF OUT: 0xFFF46559:loc_FFF46559
  FFF4650A  6156              cmp     #5, r6
  FFF4650C  244D              bgtu.b  loc_FFF46559  ; XREF OUT: 0xFFF46559:loc_FFF46559
  FFF4650E  05748F00          bsr.a   sub_FFF4F482  ; XREF OUT: 0xFFF4F482:sub_FFF4F482
  FFF46512  6101              cmp     #0, r1
  FFF46514  2145              bne.b   loc_FFF46559  ; XREF OUT: 0xFFF46559:loc_FFF46559
  FFF46516  710101            add     #0Ch+var_B, sp, r1
  FFF46519  EF62              mov.l   r6, r2
  FFF4651B  05788E00          bsr.a   sub_FFF4F393  ; XREF OUT: 0xFFF4F393:sub_FFF4F393
  FFF4651F  3F6603            rtsd    #0Ch, r6-r6
loc_FFF46522:
  ; XREF IN: 0xFFF464F4(Code_Near_Jump)
  FFF46522  FB52E0E90000      mov.l   #byte_E9E0, r5  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF46528  F453              btst    #3, [r5].b
  FFF4652A  212F              bne.b   loc_FFF46559  ; XREF OUT: 0xFFF46559:loc_FFF46559
  FFF4652C  6116              cmp     #1, r6
  FFF4652E  232B              bltu.b  loc_FFF46559  ; XREF OUT: 0xFFF46559:loc_FFF46559
  FFF46530  6156              cmp     #5, r6
  FFF46532  2427              bgtu.b  loc_FFF46559  ; XREF OUT: 0xFFF46559:loc_FFF46559
  FFF46534  054E8F00          bsr.a   sub_FFF4F482  ; XREF OUT: 0xFFF4F482:sub_FFF4F482
  FFF46538  6101              cmp     #0, r1
  FFF4653A  1A                bne.s   loc_FFF46544  ; XREF OUT: 0xFFF46544:loc_FFF46544
  FFF4653B  710101            add     #0Ch+var_B, sp, r1
  FFF4653E  EF62              mov.l   r6, r2
  FFF46540  05538E00          bsr.a   sub_FFF4F393  ; XREF OUT: 0xFFF4F393:sub_FFF4F393
loc_FFF46544:
  ; XREF IN: 0xFFF4653A(Code_Near_Jump)
  FFF46544  710101            add     #0Ch+var_B, sp, r1
  FFF46547  EF62              mov.l   r6, r2
  FFF46549  05E11400          bsr.a   sub_FFF47A2A  ; XREF OUT: 0xFFF47A2A:sub_FFF47A2A
  FFF4654D  3F6603            rtsd    #0Ch, r6-r6
loc_FFF46550:
  ; XREF IN: 0xFFF464F8(Code_Near_Jump)
  FFF46550  6136              cmp     #3, r6
  FFF46552  2407              bgtu.b  loc_FFF46559  ; XREF OUT: 0xFFF46559:loc_FFF46559
  FFF46554  EF01              mov.l   sp, r1
  FFF46556  390600            bsr.w   sub_FFF4655C  ; XREF OUT: 0xFFF4655C:sub_FFF4655C
loc_FFF46559:
  ; XREF IN: 0xFFF464DB(Code_Near_Jump), 0xFFF464FA(Code_Near_Jump), 0xFFF46504(Code_Near_Jump), 0xFFF46508(Code_Near_Jump), 0xFFF4650C(Code_Near_Jump), 0xFFF46514(Code_Near_Jump), 0xFFF4652A(Code_Near_Jump), 0xFFF4652E(Code_Near_Jump), ... (+2)
  FFF46559  3F6603            rtsd    #0Ch, r6-r6
