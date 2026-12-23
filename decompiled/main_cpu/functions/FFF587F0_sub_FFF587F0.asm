; ============================================================================
; Function: sub_FFF587F0
; Address:  0xFFF587F0 - 0xFFF58894 (size=164 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF58674 (sub_FFF5865A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF587F0:
  ; XREF IN: 0xFFF58674(Code_Near_Call)
  FFF587F0  6E6A              pushm   r6-r10
  FFF587F2  6080              sub     #8, sp
  FFF587F4  EF16              mov.l   r1, r6
  FFF587F6  055D0400          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF587FA  EF17              mov.l   r1, r7
  FFF587FC  EF01              mov.l   sp, r1
  FFF587FE  EF62              mov.l   r6, r2
  FFF58800  050AF3FF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF58804  B185              movu.b  8+var_2[sp], r5
  FFF58806  6608              mov.l   #0, r8
  FFF58808  7A75              bclr    #7, r5
  FFF5880A  5B55              movu.b  r5, r5
  FFF5880C  710906            add     #8+var_2, sp, r9
  FFF5880F  755541            cmp     #41h, r5 ; 'A'
  FFF58812  2032              beq.b   loc_FFF58844  ; XREF OUT: 0xFFF58844:loc_FFF58844
  FFF58814  FBA280120000      mov.l   #byte_1280, r10  ; XREF OUT: 0x00001280:byte_1280
  FFF5881A  755520            cmp     #20h, r5 ; ' '
  FFF5881D  2027              beq.b   loc_FFF58844  ; XREF OUT: 0xFFF58844:loc_FFF58844
loc_FFF5881F:
  ; XREF IN: 0xFFF58842(Code_Near_Jump)
  FFF5881F  5F88              movu.w  r8, r8
  FFF58821  4778              cmp     r7, r8
  FFF58823  2863              bge.b   loc_FFF58886  ; XREF OUT: 0xFFF58886:loc_FFF58886
  FFF58825  FB4299C70000      mov.l   #byte_C799, r4  ; XREF OUT: 0x0000C799:byte_C799
  FFF5882B  FED845            movu.w  [r8, r4], r5
  FFF5882E  ECA2              mov.l   [r10], r2
  FFF58830  6375              mul     #7, r5
  FFF58832  4B52              add     r5, r2
  FFF58834  6673              mov.l   #7, r3
  FFF58836  EF01              mov.l   sp, r1
  FFF58838  05C32D02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5883C  6101              cmp     #0, r1
  FFF5883E  2048              beq.b   loc_FFF58886  ; XREF OUT: 0xFFF58886:loc_FFF58886
  FFF58840  6218              add     #1, r8
  FFF58842  2EDD              bra.b   loc_FFF5881F  ; XREF OUT: 0xFFF5881F:loc_FFF5881F
loc_FFF58844:
  ; XREF IN: 0xFFF58812(Code_Near_Jump), 0xFFF5881D(Code_Near_Jump)
  FFF58844  FBA280120000      mov.l   #byte_1280, r10  ; XREF OUT: 0x00001280:byte_1280
  FFF5884A  2E36              bra.b   loc_FFF58880  ; XREF OUT: 0xFFF58880:loc_FFF58880
loc_FFF5884C:
  ; XREF IN: 0xFFF58884(Code_Near_Jump)
  FFF5884C  FB4299C70000      mov.l   #byte_C799, r4  ; XREF OUT: 0x0000C799:byte_C799
  FFF58852  FED845            movu.w  [r8, r4], r5
  FFF58855  ECA2              mov.l   [r10], r2
  FFF58857  6375              mul     #7, r5
  FFF58859  4B52              add     r5, r2
  FFF5885B  B1A3              movu.b  6[r2], r3
  FFF5885D  5895              movu.b  [r9], r5
  FFF5885F  FC3735            xor     r3, r5
  FFF58862  7A73              bclr    #7, r3
  FFF58864  7C75              btst    #7, r5
  FFF58866  2118              bne.b   loc_FFF5887E  ; XREF OUT: 0xFFF5887E:loc_FFF5887E
  FFF58868  5B33              movu.b  r3, r3
  FFF5886A  755320            cmp     #20h, r3 ; ' '
  FFF5886D  16                beq.s   loc_FFF58873  ; XREF OUT: 0xFFF58873:loc_FFF58873
  FFF5886E  755341            cmp     #41h, r3 ; 'A'
  FFF58871  210D              bne.b   loc_FFF5887E  ; XREF OUT: 0xFFF5887E:loc_FFF5887E
loc_FFF58873:
  ; XREF IN: 0xFFF5886D(Code_Near_Jump)
  FFF58873  6663              mov.l   #6, r3
  FFF58875  EF01              mov.l   sp, r1
  FFF58877  05842D02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5887B  6101              cmp     #0, r1
  FFF5887D  11                beq.s   loc_FFF58886  ; XREF OUT: 0xFFF58886:loc_FFF58886
loc_FFF5887E:
  ; XREF IN: 0xFFF58866(Code_Near_Jump), 0xFFF58871(Code_Near_Jump)
  FFF5887E  6218              add     #1, r8
loc_FFF58880:
  ; XREF IN: 0xFFF5884A(Code_Near_Jump)
  FFF58880  5F88              movu.w  r8, r8
  FFF58882  4778              cmp     r7, r8
  FFF58884  29C8              blt.b   loc_FFF5884C  ; XREF OUT: 0xFFF5884C:loc_FFF5884C
loc_FFF58886:
  ; XREF IN: 0xFFF58823(Code_Near_Jump), 0xFFF5883E(Code_Near_Jump), 0xFFF5887D(Code_Near_Jump)
  FFF58886  4778              cmp     r7, r8
  FFF58888  2907              blt.b   loc_FFF5888F  ; XREF OUT: 0xFFF5888F:loc_FFF5888F
  FFF5888A  FB8EFFFF00        mov.l   #byte_FFFF, r8  ; XREF OUT: 0x0000FFFF:byte_FFFF
loc_FFF5888F:
  ; XREF IN: 0xFFF58888(Code_Near_Jump)
  FFF5888F  EF81              mov.l   r8, r1
  FFF58891  3F6A07            rtsd    #1Ch, r6-r10
